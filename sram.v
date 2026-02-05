[05/02/26, 12:06:48 PM] Eshwar Krishna: ekkada code?
[05/02/26, 12:07:55 PM] Gowtham Madireddy Gym: module Sram(
input clk,
input we,
input reset,
input [3:0]addr,
input [7:0]din,
output reg [7:0]dout
);

reg [7:0] mem[15:0];
integer i;
always @(posedge clk or negedge reset )
begin 
if (!reset)begin
for (i =0; i<16; i= i+1)
   mem[i] <=8'b0;
dout <= 8'b0;
end
  else if (we) 
     begin
        mem[addr] <= din;
       end 
     else 
           begin
            dout <= mem[addr];
           end
   end     
endmodule






module tb_sram ();
reg clk;
reg reset;
reg we;
reg [3:0]addr;
reg [7:0]din;
wire [7:0] dout;

Sram uut (
.clk(clk),
.reset(reset),
.we(we),
.addr(addr),
.din(din),
.dout(dout)
);

always #5 clk =~clk;

initial begin
clk =0;
reset=0;
we = 0;
addr = 0;
din = 0;
 #10 we = 0;
  #10 we =1;
   addr = 4'd3; din = 8'hAA;
 #10 we = 1; addr = 4'd7; din = 8'h55;
 
    #10 we = 0; addr = 4'd3;
    #10 we = 0; addr = 4'd7;
    
  #20 $finish;
end 
endmodule    
