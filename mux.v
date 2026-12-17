module mux(
input i0,i1,
input sel,
output reg y
);
always@(*)
begin
if(sel==1)
begin
y=i1;
end
else
begin
y=i0;
end
end
endmodule
