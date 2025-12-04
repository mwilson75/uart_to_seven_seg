module uart_to_seven_seg_topTB();
localparam DATA_BITS = 8, BAUD_RATE = 115200, STOP_BITS = 1, CLK_RATE = 25000000;
localparam CLK_PER_BIT = CLK_RATE / BAUD_RATE;
reg clk = 1'b0,reset = 1'b1,in = 1'b1, serial_data,data_sent;
reg [6:0] seg0,seg1;

uart_to_seven_seg_top #(.BAUD_RATE(BAUD_RATE),.CLK_RATE(CLK_RATE),.DATA_BITS(DATA_BITS)) uut
(
    .clk(clk),
    .reset(reset),
    .incoming_data(in),
    .serial_data(serial_data),
    .data_sent(data_sent),
    .seg0(seg0),
    .seg1(seg1)
);

always #1 clk = ~clk; 

initial begin
    # (CLK_PER_BIT << 2);    
    reset <= 1'b0;
    # (CLK_PER_BIT << 2);
    in <= 1'b0;
  # (CLK_PER_BIT << 1);
    in <= 1'b1;
    # (CLK_PER_BIT << 1);
    in <= 1'b0;
    # (CLK_PER_BIT << 1);
    in <= 1'b1;
    # (CLK_PER_BIT << 1);
    in <= 1'b0;
    # (CLK_PER_BIT << 1);
    in <= 1'b1;
    # (CLK_PER_BIT << 1);
    in <= 1'b0;
    # (CLK_PER_BIT << 1);
    in <= 1'b1;
    # (CLK_PER_BIT << 1);
    in <= 1'b0;
    # (CLK_PER_BIT << 1);
    in <= 1'b1;
    # (CLK_PER_BIT << 2);
    @(data_sent);
    #10

end


endmodule