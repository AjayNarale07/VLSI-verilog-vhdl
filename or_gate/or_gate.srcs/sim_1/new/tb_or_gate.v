`timescale 1 ns / 1ps

module tb_or_gate;

reg a,b;
wire y ;
tb_or_gate uut(
.A(a),
.B(b),
.Y(y)
);

initial begin 

a=0;b=0;
#10;
a=0;b=1;
#10;
a=1;b=0;
#10;
a=1;b=1;
#10;

$finish;
end

initial begin
$monitor("Time=%0t A=%b B=%b Y=%b" ,$time,A,B,Y);
end
endmodule