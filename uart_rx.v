module uart_rx(
input clk,
input rx,
output reg [7:0] data_out,
output reg done
);

reg [3:0] state = 0;

always @(posedge clk)
begin

case(state)

0:
begin
done <= 0;
if(rx == 0)
state <= 1;
end

1: begin data_out[0] <= rx; state <= 2; end
2: begin data_out[1] <= rx; state <= 3; end
3: begin data_out[2] <= rx; state <= 4; end
4: begin data_out[3] <= rx; state <= 5; end
5: begin data_out[4] <= rx; state <= 6; end
6: begin data_out[5] <= rx; state <= 7; end
7: begin data_out[6] <= rx; state <= 8; end
8: begin data_out[7] <= rx; state <= 9; end

9:
begin
done <= 1;
state <= 0;
end

endcase

end

endmodule