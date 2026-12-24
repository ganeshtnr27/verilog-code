`timescale 1ns/1ps
module not_gate_tb;
reg a; wire y; integer i;
not_gate dut(a,y);
initial begin
for(i=0;i<2;i=i+1) begin a=i; #1; if (y !== (i==0)) $fatal(1,"Mismatch"); end
    $display("PASS: not_gate");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: not_gate"); end
endmodule
