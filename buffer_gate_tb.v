`timescale 1ns/1ps
module buffer_gate_tb;
reg a; wire y; integer i;
buffer_gate dut(a,y);
initial begin
for(i=0;i<2;i=i+1) begin a=i; #1; if (y !== (i==1)) $fatal(1,"Mismatch"); end
    $display("PASS: buffer_gate");
    $finish;
end
initial begin #10000000; $fatal(1,"Timeout: buffer_gate"); end
endmodule
