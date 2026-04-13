module top(
    input  clk,       // 50MHz
    input  rst,       // S1 button (active high)
    output vga_hs,
    output vga_vs,
    output [3:0] vga_r,
    output [3:0] vga_g,
    output [3:0] vga_b
);

wire rst_n = ~rst;

// 50MHz -> 25MHz pixel clock
reg clk_25 = 0;
always @(posedge clk) clk_25 <= ~clk_25;

// VGA 640x480 @ 60Hz timing parameters
localparam H_TOTAL  = 12'd800;
localparam H_SYNC   = 12'd96;
localparam H_BPORCH = 12'd48;
localparam H_RES    = 12'd640;
localparam V_TOTAL  = 12'd525;
localparam V_SYNC   = 12'd2;
localparam V_BPORCH = 12'd33;
localparam V_RES    = 12'd480;

wire       de;
wire [7:0] data_r, data_g, data_b;

testpattern u_pattern(
    .I_pxl_clk  (clk_25),
    .I_rst_n    (rst_n),
    .I_mode     (3'b000),   // color bar
    .I_single_r (8'hff),
    .I_single_g (8'hff),
    .I_single_b (8'hff),
    .I_h_total  (H_TOTAL),
    .I_h_sync   (H_SYNC),
    .I_h_bporch (H_BPORCH),
    .I_h_res    (H_RES),
    .I_v_total  (V_TOTAL),
    .I_v_sync   (V_SYNC),
    .I_v_bporch (V_BPORCH),
    .I_v_res    (V_RES),
    .I_hs_pol   (1'b0),     // HS active low
    .I_vs_pol   (1'b0),     // VS active low
    .O_de       (de),
    .O_hs       (vga_hs),
    .O_vs       (vga_vs),
    .O_data_r   (data_r),
    .O_data_g   (data_g),
    .O_data_b   (data_b)
);

// PmodVGA uses 4-bit per channel (upper 4 bits of 8-bit)
assign vga_r = de ? data_r[7:4] : 4'b0;
assign vga_g = de ? data_g[7:4] : 4'b0;
assign vga_b = de ? data_b[7:4] : 4'b0;

endmodule
