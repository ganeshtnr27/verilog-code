`timescale 1ns/1ps
module t_ff_tb;
reg clk=0, rst=1; reg t; wire q; reg e=0; integer i; 
always #5 clk=~clk;
t_ff dut(clk,rst,t,q);
initial begin
t=0; @(posedge clk);#1;if (q!==0) $fatal(1,"Mismatch");
@(negedge clk); rst=0;
for(i=0;i<16;i=i+1) begin t=i[0]; if(t)e=~e; #1; @(posedge clk);#1; if (q!==e) $fatal(1,"Mismatch");  @(negedge clk);end
    $display("PASS: t_ff");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: t_ff"); end
endmodule
