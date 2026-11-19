// 32 locations x 8 bits. Ports stay 32 bits wide so Lab 5 modules (ALU, MUXes) are reused.
module register_file (
    input  logic        clk, rst,
    input  logic [4:0]  A1, A2, A3,      // A1, A2 read addresses, A3 write address
    input  logic [31:0] WD3,             // write data (low 8 bits are stored)
    input  logic        WE3,             // write enable (RegWrite switch)
    input  logic [4:0]  probe_addr,      // which register to show on the display
    output logic [31:0] RD1, RD2,
    output logic [7:0]  probe_data
);
    logic [7:0] rf_regs [31:0];

    always_ff @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (int i = 0; i < 32; i++) rf_regs[i] <= i[7:0];
        end
        else if (WE3 && A3 != 5'd0) rf_regs[A3] <= WD3[7:0];   // x0 is never written
    end

    assign RD1 = (A1 == 5'd0) ? 32'd0 : {24'd0, rf_regs[A1]};
    assign RD2 = (A2 == 5'd0) ? 32'd0 : {24'd0, rf_regs[A2]};
    assign probe_data = rf_regs[probe_addr];
endmodule
