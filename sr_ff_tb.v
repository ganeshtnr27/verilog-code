`timescale 1ns/1ps
module sr_ff_tb;
reg clk=0, rst=1; reg s, r; wire q; reg e=0; integer i; wire invalid; 
always #5 clk=~clk;
sr_ff dut(clk,rst,s, r,q,invalid);
initial begin
s=0; r=0; @(posedge clk);#1;if (q!==0) $fatal(1,"Mismatch");
@(negedge clk); rst=0;
for(i=0;i<16;i=i+1) begin {s,r}=i[1:0];case({s,r})1:e=0;2:e=1;endcase #1; @(posedge clk);#1; if (q!==e) $fatal(1,"Mismatch"); if (invalid !== (s&r)) $fatal(1,"Mismatch"); @(negedge clk);end
    $display("PASS: sr_ff");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: sr_ff"); end
endmodule
