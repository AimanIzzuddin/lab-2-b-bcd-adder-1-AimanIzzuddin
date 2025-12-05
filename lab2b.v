`timescale 1ns/1ps
module lab2b (
    input cin,
    input [3:0] a,
    input [3:0] b,
    output reg [6:0] d1,
    output reg [6:0] d0
);

    reg [4:0] sum;
    reg [3:0] d0_val;
    reg greater;

    // 7-segment decoder for BCD 0–9 (common anode)
    function [6:0] bcd_to_7seg;
        input [3:0] bcd;
        begin
            case (bcd)
                4'd0: bcd_to_7seg = 7'b1000000; // 0
                4'd1: bcd_to_7seg = 7'b1111001; // 1
                4'd2: bcd_to_7seg = 7'b0100100; // 2
                4'd3: bcd_to_7seg = 7'b0110000; // 3
                4'd4: bcd_to_7seg = 7'b0011001; // 4
                4'd5: bcd_to_7seg = 7'b0010010; // 5
                4'd6: bcd_to_7seg = 7'b0000010; // 6
                4'd7: bcd_to_7seg = 7'b1111000; // 7
                4'd8: bcd_to_7seg = 7'b0000000; // 8
                4'd9: bcd_to_7seg = 7'b0010000; // 9
                default: bcd_to_7seg = 7'b1111111; // blank
            endcase
        end
    endfunction

    // Function for circuitB segment (shows 1 if greater=1)
    function [6:0] circuitB_seg;
        input gr;
        begin
            if (gr == 1'b1)
                circuitB_seg = 7'b1111001; // "1"
            else
                circuitB_seg = 7'b1000000; // "0"
        end
    endfunction

    always @(*) begin
        sum = a + b + cin;
        if (sum > 9)
            greater = 1;
        else
            greater = 0;

        if (greater)
            d0_val = sum - 10;
        else
            d0_val = sum;

        d0 = bcd_to_7seg(d0_val);
        d1 = circuitB_seg(greater);
    end

endmodule
