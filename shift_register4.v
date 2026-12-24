`timescale 1ns/1ps
module shift_register4(input wire clk,rst,input wire [1:0] mode,input wire serial_left,serial_right,input wire [3:0] parallel_in,output reg [3:0] q);
    // 00 hold, 01 shift right (serial_right enters MSB), 10 shift left, 11 parallel load.
    always @(posedge clk) begin
        if(rst) q <= 0;
        else case(mode)
            2'b01:q<={serial_right,q[3:1]};
            2'b10:q<={q[2:0],serial_left};
            2'b11:q<=parallel_in;
            default:q<=q;
        endcase
    end
endmodule
