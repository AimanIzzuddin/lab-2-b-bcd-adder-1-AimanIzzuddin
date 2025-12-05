`timescale 1ns/1ps
module lab2b_tb;

    reg  [3:0] a, b;         // Input stimulus
    reg cin;
    wire [6:0] d1, d0;    // 7-segment outputs (common anode, a->g)

    integer i, j, k, errors;
    reg [3:0] d0_val;
    reg [6:0] exp_d0, exp_d1;
    reg greater;
    reg [4:0] sum;

    lab2b uut (.cin(cin), .a(a), .b(b), .d1(d1), .d0(d0) );

    //========================================================
    // Convert a 4-bit BCD value to 7-segment (a->g)
    //========================================================
    task bcd_to_7seg;
        input [3:0] bcd;
        output [6:0] seg;
        begin
            case (bcd)
                4'd0: seg = 7'b1000000; // 0
                4'd1: seg = 7'b1111001; // 1
                4'd2: seg = 7'b0100100; // 2
                4'd3: seg = 7'b0110000; // 3
                4'd4: seg = 7'b0011001; // 4
                4'd5: seg = 7'b0010010; // 5
                4'd6: seg = 7'b0000010; // 6
                4'd7: seg = 7'b1111000; // 7
                4'd8: seg = 7'b0000000; // 8
                4'd9: seg = 7'b0010000; // 9 
                default: seg = 7'b1111111; // blank 
            endcase 
        end 
    endtask 
    
    //======================================================== 
    // circuitB output (0 or 1) 
    //======================================================== 
    
    task circuitB_seg; 
        input gr; 
        output [6:0] seg; 
        
        begin if (gr == 1'b1) 
            seg = 7'b1111001; // "1" 
            else seg = 7'b1000000; // "0" 
        end 
    endtask 
    //======================================================== 
    // Test Procedure 
    //======================================================== 
    initial 
        begin 
            errors = 0; 
            $display("======================================================"); 
            $display(" Running Simulation for lab2b (Verilog-2001 Testbench, BCD addition and display)"); 
            $display("======================================================"); 
            
            for (i = 0; i < 16; i = i + 1) 
		for (j=0; j<16; j= j+1)
			for(k=0; k<2; k=k+1)
            begin 
                a = i[3:0]; 
				b = j[3:0];
				cin = k[0];
                #10; // Wait for propagation in uut
				sum = a+b+cin;
				if(sum<20) begin
                    	greater = (sum > 9); 
                    	if (greater == 1'b0) 
                        	d0_val = sum; 
                    	else 
                        	d0_val = sum - 10; 
                    	// Compute expected outputs using tasks 
                    	bcd_to_7seg(d0_val, exp_d0); 
                    	circuitB_seg(greater, exp_d1); 
                    	if (d0 !== exp_d0 || d1 !== exp_d1) 
                        begin 
                           		$display("❌ ERROR at sum = %d (greater=%b)", sum, greater); 
                           		$display("Expected d1=%b, d0=%b", exp_d1, exp_d0); 
                           		$display("Got      d1=%b, d0=%b", d1, d0); 
                           		errors = errors + 1; 
                        end 
                    	else 
                        begin 
                           		$display("✅ sum=%2d OK (greater=%b)", sum, greater); 
                        end 
                	end 
			end
            if (errors == 0) 
                begin 
                    $display("======================================================"); 
                    $display(" ✅ ALL TESTS PASSED SUCCESSFULLY ✅ "); 
                    $display("======================================================"); 
                end 
            else 
                begin $display("======================================================"); 
                    $display(" ❌ TEST FAILED with %0d error(s)", errors); 
                    $display("======================================================"); 
                end 
            $finish; 
        end 
endmodule

