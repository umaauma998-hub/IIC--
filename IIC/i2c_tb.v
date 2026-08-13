`timescale 1ns/1ps

module i2c_tb;

reg clk;
reg rst;
reg start;
reg [6:0] slave_addr;
reg [7:0] data_in;

wire done;
wire ack;

i2c_top DUT(
    .clk(clk),
    .rst(rst),
    .start(start),
    .slave_addr(slave_addr),
    .data_in(data_in),
    .done(done),
    .ack(ack)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    rst = 1;
    start = 0;
    slave_addr = 7'h42;
    data_in = 8'hA5;

    #20 rst = 0;
    #20 start = 1;
    #10 start = 0;

    #200 $finish;
end

initial
begin
    $dumpfile("i2c.vcd");
    $dumpvars(0, i2c_tb);
end

endmodule