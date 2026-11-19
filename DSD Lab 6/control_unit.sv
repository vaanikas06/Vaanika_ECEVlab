// Decodes MIPS op/funct into the Lab 5 control signals.
// RegWrite and MemWrite come from board switches, not from here.
module control_unit (
    input  logic [5:0] op, funct,
    output logic       RegDst, ALUSrc, MemtoReg,
    output logic [2:0] ALUControl            // 010 add, 110 sub
);
    always_comb begin
        RegDst = 1'b0; ALUSrc = 1'b0; MemtoReg = 1'b0; ALUControl = 3'b010;
        case (op)
            6'b000000: begin                       // R-type (also the nop and BEQ-not-taken words)
                RegDst = 1'b1;
                ALUControl = (funct == 6'b100010) ? 3'b110 : 3'b010;
            end
            6'b100011: begin ALUSrc = 1'b1; MemtoReg = 1'b1; end   // LW
            6'b101011: begin ALUSrc = 1'b1; end                    // SW
            default: ;
        endcase
    end
endmodule
