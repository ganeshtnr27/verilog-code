`timescale 1ns/1ps
module t_latch_tb;
reg en=0,rst=1; reg t; wire q; reg e=0; integer i; 
t_latch dut(en,rst,t,q);
initial begin
t=0; #2;if (q!==0) $fatal(1,"Mismatch"); rst=0;
for(i=0;i<16;i=i+1) begin en=0; t=i[0]; #2; if (q!==e) $fatal(1,"closed gate hold"); en=1; if(t)e=~e; #2; if (q!==e) $fatal(1,"open gate result"); #5; if (q!==e) $fatal(1,"no oscillation"); end
en=0;
    $display("PASS: t_latch");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: t_latch"); end
endmodule
