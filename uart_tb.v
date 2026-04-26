module uart_tb;

reg clk = 0;
reg start;
reg [7:0] data_in;
wire tx;
wire done_tx;

wire [7:0] data_out;
wire done_rx;

uart_tx transmitter(
.clk(clk),
.start(start),
.data_in(data_in),
.tx(tx),
.done(done_tx)
);

uart_rx receiver(
.clk(clk),
.rx(tx),
.data_out(data_out),
.done(done_rx)
);

always #5 clk = ~clk;

initial
begin

start = 0;
data_in = 8'b10101010;

#10 start = 1;
#10 start = 0;

#200 $finish;

end

endmodule