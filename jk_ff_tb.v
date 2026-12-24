`timescale 1ns/1ps
module jk_ff_tb;
reg clk=0, rst=1; reg j, k; wire q; reg e=0; integer i; 
always #5 clk=~clk;
jk_ff dut(clk,rst,j, k,q);
initial begin
j=0; k=0; @(posedge clk);#1;if (q!==0) $fatal(1,"Mismatch");
@(negedge clk); rst=0;
for(i=0;i<16;i=i+1) begin {j,k}=i[1:0]; case({j,k}) 1:e=0;2:e=1;3:e=~e;endcase #1; @(posedge clk);#1; if (q!==e) $fatal(1,"Mismatch");  @(negedge clk);end
    $display("PASS: jk_ff");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: jk_ff"); end
endmodule
