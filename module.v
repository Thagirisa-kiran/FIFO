module syn_fifo #(parameter depth=8,width=8,add=$clog2(depth))
(input clk,rst,rd,wr,input [width-1:0]din,output reg [width-1:0]dout,output full,empty );
reg [width-1:0] mem [0:depth-1];
reg [add-1:0] wr_ptr;
reg [add-1:0] rd_ptr;
reg [add:0]count;

assign full=(count==depth);
assign empty=(count==0);
always @(posedge clk) begin
if(rst) begin
count<=0;
wr_ptr<=0;
rd_ptr<=0;
dout<=0;
end 
else begin
if(wr && !full) begin
mem[wr_ptr]<=din;
if(wr_ptr==depth-1)
wr_ptr<=0;
else wr_ptr<=wr_ptr+1;
end
if(rd && !empty) begin
dout<=mem[rd_ptr];
if(rd_ptr==depth-1)
rd_ptr<=0;
else rd_ptr<=rd_ptr+1;
end
case({wr && !full,rd && !empty})
2'b10:count<=count+1;
2'b01:count<=count-1;
2'b11:count<=count;
default: count <= count;
endcase
end
end
endmodule