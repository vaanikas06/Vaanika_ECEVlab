// 32 locations x 8 bits.
module data_memory (
    input  logic        clk, rst,
    input  logic [31:0] A,               // byte address (low 5 bits used)
    input  logic [31:0] WD,              // write data (low 8 bits are stored)
    input  logic        WE,              // write enable (MemWrite switch)
    output logic [31:0] RD,
    output logic [7:0]  probe_data       // value at the addressed location, for the display
);
    logic [7:0] data_regs [31:0];

    always_ff @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (int i = 0; i < 32; i++) data_regs[i] <= i[7:0];
        end
        else if (WE) data_regs[A[4:0]] <= WD[7:0];
    end

    assign RD = {24'd0, data_regs[A[4:0]]};
    assign probe_data = data_regs[A[4:0]];
endmodule
