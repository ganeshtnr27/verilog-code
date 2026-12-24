`timescale 1ns/1ps
module mux9to1(input wire [8:0] d, input wire [3:0] sel, output wire y);
    wire g0,g1,chosen;
    wire [1:0] group_sel = sel[3:2];
    mux4to1 M0(d[3:0],sel[1:0],g0);
    mux4to1 M1(d[7:4],sel[1:0],g1);
    mux4to1 M2({1'b0,d[8],g1,g0},group_sel,chosen);
    // Binary selectors outside the input range return zero.
    assign y = (sel < 9) ? chosen : 1'b0;
endmodule
