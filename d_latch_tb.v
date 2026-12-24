`timescale 1ns/1ps
module d_latch_tb;
reg en=0,rst=1; reg d; wire q; reg e=0; integer i; 
d_latch dut(en,rst,d,q);
initial begin
d=0; #2;if (q!==0) $fatal(1,"Mismatch"); rst=0;
for(i=0;i<16;i=i+1) begin en=0; d=i[0]; #2; if (q!==e) $fatal(1,"closed gate hold"); en=1; e=d; #2; if (q!==e) $fatal(1,"open gate result"); #5; if (q!==e) $fatal(1,"no oscillation"); end
en=0;
    $display("PASS: d_latch");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: d_latch"); end
endmodule
