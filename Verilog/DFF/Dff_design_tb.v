module dff(input clk, input rst, input d, output q );
reg q_r;
always @(posedge clk)begin
  if(rst) begin
    q_r = 1'b0;
  end
  else begin
    q_r<=d; 
  end
end
assign q = q_r;

endmodule

module top;
reg clk,rst,d;
wire q;
integer i;
dff dut(.clk(clk), .rst(rst), .d(d), .q(q) );

initial begin
  clk=0;
  forever #1 clk=!clk;
end

initial begin
  rst = 1;
  repeat (2) @(posedge clk) rst = 0;
end

initial begin
  $monitor("time = %03d : d = %0d  |  q = %0d",$time,q,d);
  for (i=0;i<=20;i=i+1)begin
    d=$random;
    #3;
  end
#5 $stop;
end

endmodule
