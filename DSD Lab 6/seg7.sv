// Two-digit decimal display, active-low segments {g,f,e,d,c,b,a}. Shows value mod 100.
module seg7_digit (input logic [3:0] d, output logic [6:0] seg);
    always_comb begin
        case (d)
            4'd0: seg = 7'b1000000;  4'd1: seg = 7'b1111001;
            4'd2: seg = 7'b0100100;  4'd3: seg = 7'b0110000;
            4'd4: seg = 7'b0011001;  4'd5: seg = 7'b0010010;
            4'd6: seg = 7'b0000010;  4'd7: seg = 7'b1111000;
            4'd8: seg = 7'b0000000;  4'd9: seg = 7'b0010000;
            default: seg = 7'b1111111;
        endcase
    end
endmodule

module display2 (input logic [7:0] value, output logic [13:0] segments); // {tens, ones}
    logic [7:0] v;
    logic [3:0] tens, ones;
    assign v    = value % 8'd100;
    assign tens = v / 8'd10;
    assign ones = v % 8'd10;
    seg7_digit t (.d(tens), .seg(segments[13:7]));
    seg7_digit o (.d(ones), .seg(segments[6:0]));
endmodule
