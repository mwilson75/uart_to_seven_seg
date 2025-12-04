module uart_to_seven_seg_top #(parameter BAUD_RATE = 115200,
                               parameter DATA_BITS = 8,
                               parameter STOP_BITS = 1,
                               parameter CLK_RATE = 25000000)
(
    input clk,
    input incoming_data,
    input reset,
    output serial_data,
    output data_sent,
    output [6:0] seg0,
    output [6:0] seg1
);
wire [DATA_BITS - 1 : 0] to_seven_seg;
wire data_valid;
reg [6:0] r_seg0,r_seg1;
wire [6:0] ones, tens;
uart_rx #(.BAUD_RATE(BAUD_RATE),.CLK_RATE(CLK_RATE),.DATA_BITS(DATA_BITS)) uart_rx_inst
(
    .clk(clk),
    .reset(reset),
    .incoming_data(incoming_data),
    .is_data_valid(data_valid),
    .data(to_seven_seg)
);

uart_tx #(.BAUD_RATE(BAUD_RATE),.CLK_RATE(CLK_RATE),.DATA_BITS(DATA_BITS)) uart_tx_inst
(
    .clk(clk),
    .enable(data_valid),
    .outgoing_data(to_seven_seg),
    .data_sent(data_sent),
    .data_bit(serial_data)
);


seven_seg_driver seven_seg_ones
(
    .number(to_seven_seg[3:0]),
    .display_out(ones)
);

seven_seg_driver seven_seg_tens
(
    .number(to_seven_seg[7:4]),
    .display_out(tens)
);

always @(posedge clk) begin
    if (data_valid) begin
        r_seg0 <= ones;
        r_seg1 <= tens;
    end
    else begin
        r_seg0 <= r_seg0;
        r_seg1 <= r_seg1;
    end

end

assign seg0 = r_seg0;
assign seg1 = r_seg1;
endmodule