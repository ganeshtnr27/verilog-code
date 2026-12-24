`timescale 1ns/1ps
module xnor_gate(input wire a, b, output wire y);
    assign y = ~(a ^ b);
endmodule
