#include <stdint.h>
#include "xil_io.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "PmodAD1.h"
#include "PmodDA1.h"

/* ---------- Base addresses (Vivado default IP names; check xparameters.h if a name differs) ---------- */
#define AD1_BASE   XPAR_PMODAD1_0_AXI_LITE_SAMPLE_BASEADDR
#define DA1_BASE   XPAR_PMODDA1_0_AXI_LITE_SPI_BASEADDR
#if defined(XPAR_AXI_GPIO_0_BASEADDR)
  #define GPIO_BASE XPAR_AXI_GPIO_0_BASEADDR
#elif defined(XPAR_GPIO_BASEADDR)
  #define GPIO_BASE XPAR_GPIO_BASEADDR
#else
  #define GPIO_BASE 0x41200000u   /* CHECK Address Editor: axi_gpio_0 */
#endif
#if defined(XPAR_AXI_FIFO_MM_S_0_BASEADDR)
  #define FIFOD_BASE XPAR_AXI_FIFO_MM_S_0_BASEADDR   /* first FIFO = data (to/from FIR S/M_AXIS_DATA) */
#elif defined(XPAR_FIFO_DATA_BASEADDR)
  #define FIFOD_BASE XPAR_FIFO_DATA_BASEADDR
#else
  #define FIFOD_BASE 0x43C00000u  /* CHECK Address Editor: fifo_data */
#endif
#if defined(XPAR_AXI_FIFO_MM_S_1_BASEADDR)
  #define FIFOC_BASE XPAR_AXI_FIFO_MM_S_1_BASEADDR   /* second FIFO = config (to FIR S_AXIS_CONFIG) */
#elif defined(XPAR_FIFO_CFG_BASEADDR)
  #define FIFOC_BASE XPAR_FIFO_CFG_BASEADDR
#else
  #define FIFOC_BASE 0x43C10000u  /* CHECK Address Editor: fifo_cfg */
#endif

/* ---------- AXI4-Stream FIFO registers (PG080, AXI4-Lite data interface) ---------- */
#define FF_ISR   0x00
#define FF_TDFR  0x08   /* write 0xA5: reset TX FIFO */
#define FF_TDFV  0x0C   /* TX vacancy */
#define FF_TDFD  0x10   /* TX data write */
#define FF_TLR   0x14   /* TX length in bytes: starts the packet */
#define FF_RDFR  0x18   /* write 0xA5: reset RX FIFO */
#define FF_RDFO  0x1C   /* RX occupancy */
#define FF_RDFD  0x20   /* RX data read */
#define FF_RLR   0x24   /* RX packet length */
#define FF_SRR   0x28   /* write 0xA5: reset whole core */

/* ---------- Sample rate ---------- */
#define FS_HZ          48000u
#if defined(XPAR_CPU_CORTEXA9_0_CPU_CLK_FREQ_HZ)
  #define CPU_HZ       XPAR_CPU_CORTEXA9_0_CPU_CLK_FREQ_HZ  /* from the PS settings (650 MHz on Zybo) */
#else
  #define CPU_HZ       650000000u
#endif
#define TIMER_HZ       (CPU_HZ / 2u)           /* private timer runs at CPU/2 */
#define TIMER_LOAD     (TIMER_HZ / FS_HZ - 1u) /* 6943 -> 48.0 kHz */

/* ---------- Cortex-A9 private timer (fixed address) ---------- */
#define PTMR_BASE      0xF8F00600u
#define PTMR_LOAD      (PTMR_BASE + 0x00)
#define PTMR_COUNT     (PTMR_BASE + 0x04)
#define PTMR_CTRL      (PTMR_BASE + 0x08)
#define PTMR_ISR       (PTMR_BASE + 0x0C)

/* ---------- AXI GPIO registers ---------- */
#define GPIO_SW        (GPIO_BASE + 0x00)  /* channel 1 data: switches */
#define GPIO_LED       (GPIO_BASE + 0x08)  /* channel 2 data: LEDs */

/* ---------- Filter modes ----------
 * The coefficients (4 sets x 31 taps, Q1.15) are NOT in this C file: they are in fir_coefs.coe,
 * loaded into the FIR Compiler and built into the bitstream. C only picks which set to use. */
#define NTAPS 31
static const char *MODE_NAME[4] = { "BYPASS", "LOW-PASS 4k", "HIGH-PASS 9k", "BAND-PASS 6-12k" };

/* ---------- Pmod ADC / DAC (Digilent drivers) ---------- */
static PmodAD1 ad1;
static PmodDA1 da1;

/* PmodAD1 IP samples continuously in hardware; this reads the latest channel-1 (A1) sample, 0..4095 */
static inline int32_t adc_read(void)
{
    AD1_RawData raw;
    AD1_GetSample(&ad1, &raw);
    return raw[0] & 0x0FFF;
}

/* PmodDA1 is 8-bit, 0..3.3 V. Input v is 0..4095 (12-bit scale). */
static inline void dac_write(int32_t v)
{
    DA1_WritePhysicalValue(&da1, (float)v * (3.3f / 4096.0f));
}

/* ---------- Hardware FIR (FIR Compiler in the PL) ---------- */
static int hw_shift = 15;   /* set by hw_fir_calibrate() */

static void fifo_init(uint32_t base)
{
    Xil_Out32(base + FF_SRR, 0xA5);
    Xil_Out32(base + FF_TDFR, 0xA5);
    Xil_Out32(base + FF_RDFR, 0xA5);
    Xil_Out32(base + FF_ISR, 0xFFFFFFFF);
}

/* Select coefficient set 0-3: one 4-byte packet on the FIR config channel (low 8 bits used) */
static void hw_fir_set_mode(uint32_t m)
{
    Xil_Out32(FIFOC_BASE + FF_TDFD, m & 0x3);
    Xil_Out32(FIFOC_BASE + FF_TLR, 4);
}

/* Push one sample into the FIR Compiler, wait for its output, return the raw 32-bit result */
static int32_t hw_fir_raw(int32_t x)
{
    Xil_Out32(FIFOD_BASE + FF_TDFD, (uint32_t)(x & 0xFFFF));   /* 16-bit signed sample */
    Xil_Out32(FIFOD_BASE + FF_TLR, 4);                          /* one-word packet, TLAST */
    uint32_t guard = 0;
    while (Xil_In32(FIFOD_BASE + FF_RDFO) == 0) {
        if (++guard > 100000) return 0;                         /* FIR not answering */
    }
    (void)Xil_In32(FIFOD_BASE + FF_RLR);                        /* must read length first */
    return (int32_t)Xil_In32(FIFOD_BASE + FF_RDFD);
}

static inline int32_t hw_fir_step(int32_t x)
{
    int32_t r = hw_fir_raw(x);
    return (hw_shift >= 0) ? (r >> hw_shift) : (r << -hw_shift);
}

/* The FIR Compiler drops (full_width - 32) LSBs. Find that by sending a DC level of 1000
 * through the bypass set (center tap 32767) and see how big it comes out. */
static int hw_fir_calibrate(void)
{
    hw_fir_set_mode(0);
    int32_t r = 0;
    for (int i = 0; i < 64; i++) r = hw_fir_raw(1000);
    if (r <= 0) { xil_printf("HW FIR calibration FAILED (raw=%d). Check FIFO/FIR wiring.\r\n", (int)r); return -1; }
    int best_k = 0; int32_t best_err = 0x7FFFFFFF;
    for (int k = 0; k <= 20; k++) {
        int32_t expect = 32767000 >> k;
        int32_t err = expect > r ? expect - r : r - expect;
        if (err < best_err) { best_err = err; best_k = k; }
    }
    hw_shift = 15 - best_k;
    xil_printf("HW FIR ok: raw DC=%d, dropped LSBs=%d, shift=%d\r\n", (int)r, best_k, hw_shift);
    return 0;
}

int main(void)
{
    xil_printf("\r\n=== Zybo FIR filter: Fs=%d Hz, %d taps ===\r\n", FS_HZ, NTAPS);
    xil_printf("AD1 @ 0x%08x  DA1 @ 0x%08x  GPIO @ 0x%08x\r\n",
               (unsigned)AD1_BASE, (unsigned)DA1_BASE, (unsigned)GPIO_BASE);
    xil_printf("FIFO_DATA @ 0x%08x  FIFO_CFG @ 0x%08x\r\n", (unsigned)FIFOD_BASE, (unsigned)FIFOC_BASE);
    fifo_init(FIFOD_BASE);
    fifo_init(FIFOC_BASE);
    hw_fir_calibrate();   /* sets hw_shift (14 on our board) */

    AD1_begin(&ad1, AD1_BASE);
    DA1_begin(&da1, DA1_BASE);
    for (volatile int i = 0; i < 1000; i++) { }   /* AD1 power-up, > 1 us */

    /* Private timer: auto-reload, enabled, prescaler 0, no IRQ */
    Xil_Out32(PTMR_CTRL, 0);
    Xil_Out32(PTMR_LOAD, TIMER_LOAD);
    Xil_Out32(PTMR_ISR, 1);
    Xil_Out32(PTMR_CTRL, 0x3);

    uint32_t sw_prev = 0xFFFFFFFF, mode = 0;
    uint32_t tick = 0, overruns = 0, max_busy = 0;
    int32_t  last_in = 0, last_out = 0;

    while (1) {
        /* wait for the next 1/48000 s tick */
        while ((Xil_In32(PTMR_ISR) & 1u) == 0) { }
        Xil_Out32(PTMR_ISR, 1);

        /* ---- the real-time part ---- */
        int32_t x = adc_read() - 2048;                  /* 0..4095 -> -2048..2047 */
        int32_t y = hw_fir_step(x) + 2048;              /* filter in the PL, back to 0..4095 */
        if (y < 0) y = 0; else if (y > 4095) y = 4095;
        dac_write(y);

        uint32_t busy = TIMER_LOAD - Xil_In32(PTMR_COUNT);  /* timer ticks used this sample */
        if (busy > max_busy) max_busy = busy;
        if (Xil_In32(PTMR_ISR) & 1u) overruns++;           /* next tick already passed */
        last_in = x; last_out = y;

        /* ---- housekeeping, every 256 samples (~5 ms) ---- */
        if ((++tick & 0xFF) == 0) {
            uint32_t sw = Xil_In32(GPIO_SW) & 0xF;
            if (sw != sw_prev) {
                mode = sw & 0x3;
                hw_fir_set_mode(mode);                  /* FIFO 1 -> FIR config channel */
                sw_prev = sw;
                xil_printf("mode %d: %s\r\n", (int)mode, MODE_NAME[mode]);
            }
            Xil_Out32(GPIO_LED, mode);
        }
        if (tick >= 5u * FS_HZ) {   /* every ~5 s */
            tick = 0;
            /* busy ticks are at CPU/2 */
            xil_printf("max loop %d us of %d us, overruns %d, last in %d out %d\r\n",
                       (int)(max_busy / (TIMER_HZ / 1000000u)), (int)(1000000 / FS_HZ), (int)overruns,
                       (int)last_in, (int)last_out);
            max_busy = 0;
        }
    }
    return 0;
}
