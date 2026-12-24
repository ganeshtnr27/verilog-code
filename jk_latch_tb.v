`timescale 1ns/1ps
module jk_latch_tb;
reg en=0,rst=1; reg j, k; wire q; reg e=0; integer i; 
jk_latch dut(en,rst,j, k,q);
initial begin
j=0; k=0; #2;if (q!==0) $fatal(1,"Mismatch"); rst=0;
for(i=0;i<16;i=i+1) begin en=0; {j,k}=i[1:0]; #2; if (q!==e) $fatal(1,"closed gate hold"); en=1; case({j,k})1:e=0;2:e=1;3:e=~e;endcase #2; if (q!==e) $fatal(1,"open gate result"); #5; if (q!==e) $fatal(1,"no oscillation"); end
en=0;
    $display("PASS: jk_latch");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: jk_latch"); end
endmodule
