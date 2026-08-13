module i2c_top(
    input clk,
    input rst,
    input start,
    input [6:0] slave_addr,
    input [7:0] data_in,
    output done,
    output ack
);

wire scl;
wire sda;

i2c_master master(
    .clk(clk),
    .rst(rst),
    .start(start),
    .slave_addr(slave_addr),
    .data_in(data_in),
    .scl(scl),
    .sda(sda),
    .done(done)
);

i2c_slave slave(
    .scl(scl),
    .sda(sda),
    .ack(ack)
);

endmodule