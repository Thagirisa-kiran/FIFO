module tb;
parameter depth=8;
parameter width=8;
parameter add=$clog2(depth);
reg clk,rst,rd,wr;
reg [width-1:0]din;
wire [width-1:0]dout;
wire full,empty;
syn_fifo #(depth,width,add) uut
(clk,rst,rd,wr,din,dout,full,empty );
always #5 clk= ~clk;
initial begin
$display("rd wr din dout count full empty" );
$monitor("%b  %b %d %d    %d    %b    %b", rd,wr,din,dout,uut.count,full,empty);
rst=1;clk=0;rd=0;wr=0;din=0;#20;
rst=0;
wr=1; din=8'd10;#10;
din=8'd20;#10;
din=8'd50;#10;
din=8'd40;#10;
wr=0;#20;
rd=1;#40;
rd=0;#20;
$finish;
end
endmodule