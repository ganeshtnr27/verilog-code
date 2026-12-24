`timescale 1ns/1ps
module sr_latch_tb;
reg en=0,rst=1; reg s, r; wire q; reg e=0; integer i; wire invalid;
sr_latch dut(en,rst,s, r,q,invalid);
initial begin
s=0; r=0; #2;if (q!==0) $fatal(1,"Mismatch"); rst=0;
for(i=0;i<16;i=i+1) begin en=0; {s,r}=i[1:0]; #2; if (q!==e) $fatal(1,"closed gate hold"); en=1; case({s,r})1:e=0;2:e=1;endcase #2; if (q!==e) $fatal(1,"open gate result"); #5; if (q!==e) $fatal(1,"no oscillation"); end
en=0;
    $display("PASS: sr_latch");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: sr_latch"); end
endmodule
