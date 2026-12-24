`timescale 1ns/1ps
// Exactly three 4:1 MUX modules, no additional data/decoder logic.
// For d[0..7], bank equals group 0 or 1, lane equals the low two input-index bits.
// For d[8], bank=2; for d[9], bank=3; lane is ignored.
module mux10to1_encoded(input wire [9:0] d, input wire [1:0] lane, bank, output wire y);
    wire g0,g1;
    mux4to1 M0(d[3:0],lane,g0);
    mux4to1 M1(d[7:4],lane,g1);
    mux4to1 M2({d[9],d[8],g1,g0},bank,y);
endmodule
