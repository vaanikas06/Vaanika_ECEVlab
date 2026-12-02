module instruction_memory(
    input logic clk, rst,
    input logic[2:0] A_sw, // which instruction the switches pick
    input logic[3:0] beq_sw, // beq condition
    output logic[31:0] instruction
);

    reg [31:0] ins_regs [5:0];
    logic[2:0] internal_addr;

    // load the instructions when rst = 0
    // board number 542, MSB = 5, LSB = 2
    always_ff @(posedge clk or negedge rst) begin
        if (!rst) begin
            ins_regs[0] <= 32'b0; // does nothing
            ins_regs[1] <= 32'b000000_00010_00010_01010_00000_100000; // add rf[10] <- rf[2] + rf[2] (LSB + 2 = 4) sw =1
            ins_regs[2] <= 32'b000000_00101_00011_00111_00000_100010; // sub rf[7] <- rf[5] - rf[3] (MSB - 3 = 2)  sw= 2]
            ins_regs[3] <= 32'b100011_00000_01000_0000_0000_0000_0101; // lw rf[8] <- mem[5] (MSB)  sw=3]
            ins_regs[4] <= 32'b101011_00000_00010_0000_0000_0000_0010; // sw rf[2] -> mem[2] (rf[LSB]) sw=4
            ins_regs[5] <= 32'b000000_00000_00000_0000_0000_0000_0010; // beq, target is instruction 2 (sub) sw=5
        end
    end
	 
	 // sw[3] = reg write sw[4] = mem write sw[8:5] = beq

    // beq mux, last digit of board number is 2
    assign internal_addr = (A_sw == 5 && beq_sw == 2) ? ins_regs[5][2:0] : A_sw; // jump to the target

    // beq without the right beq_sw does nothing, 6 and 7 are empty
    assign instruction = (A_sw == 5 && beq_sw != 2) ? 32'b0 :
                         (internal_addr > 5) ? 32'b0 : ins_regs[internal_addr];
endmodule
