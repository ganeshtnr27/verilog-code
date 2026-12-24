`timescale 1ns/1ps
module d_ff_tb;
reg clk=0, rst=1; reg d; wire q; reg e=0; integer i; 
always #5 clk=~clk;
d_ff dut(clk,rst,d,q);
initial begin
d=0; @(posedge clk);#1;if (q!==0) $fatal(1,"Mismatch");
@(negedge clk); rst=0;
for(i=0;i<16;i=i+1) begin d=i[0]; e=d; #1; @(posedge clk);#1; if (q!==e) $fatal(1,"Mismatch");  @(negedge clk);end
    $display("PASS: d_ff");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: d_ff"); end
endmodule
