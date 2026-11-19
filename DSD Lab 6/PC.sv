// Top-level module
module PC(
    input  logic        clk,
    input  logic        rst,                 // active low: pulse 0 then 1 to load instructions
    input  logic [2:0]  instruction_A,       // slot 0-5
    input  logic        RegWrite, MemWrite,  // switches
    input  logic [3:0]  beq_sw,
    output logic [13:0] reg_probe_segments,  // 2 digits
    output logic [13:0] data_probe_segments  // 2 digits
);
    logic [31:0] instruction, RD1, RD2, SignImm, SrcB, ALUResult, dm_RD, Result;
    logic [4:0]  WriteReg;
    logic [2:0]  ALUControl;
    logic        RegDst, ALUSrc, MemtoReg;
    logic [7:0]  reg_probe, data_probe;

    instruction_memory im (
        .clk(clk), .rst(rst), .A_sw(instruction_A), .beq_sw(beq_sw), .instruction(instruction));

    control_unit cu (.op(instruction[31:26]), .funct(instruction[5:0]),
        .RegDst(RegDst), .ALUSrc(ALUSrc), .MemtoReg(MemtoReg), .ALUControl(ALUControl));

    sign_extend se (.Imm(instruction[15:0]), .SignImm(SignImm));

    MUX_RegDst m_rd (.RegDst(RegDst), .rt(instruction[20:16]), .rd(instruction[15:11]), .WriteReg(WriteReg));

    register_file rf (.clk(clk), .rst(rst),
        .A1(instruction[25:21]), .A2(instruction[20:16]), .A3(WriteReg),
        .WD3(Result), .WE3(RegWrite),
        .probe_addr(WriteReg), .RD1(RD1), .RD2(RD2), .probe_data(reg_probe));

    MUX_ALUSrc m_as (.ALUSrc(ALUSrc), .RD2(RD2), .SignImm(SignImm), .SrcB(SrcB));

    ALU alu (.SrcA(RD1), .SrcB(SrcB), .ALUControl(ALUControl), .ALUResult(ALUResult));

    data_memory dm (.clk(clk), .rst(rst), .A(ALUResult), .WD(RD2), .WE(MemWrite),
        .RD(dm_RD), .probe_data(data_probe));

    MUX_MemtoReg m_mr (.MemtoReg(MemtoReg), .ALUResult(ALUResult), .RD(dm_RD), .MemtoReg_out(Result));

    display2 d_reg  (.value(reg_probe),  .segments(reg_probe_segments));
    display2 d_data (.value(data_probe), .segments(data_probe_segments));
endmodule
