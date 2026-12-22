module mac_np(input clk, rst, input [15:0] a, b, output reg [39:0] acc);
  reg [15:0] a_r, b_r;
  wire [31:0] p = a_r * b_r;
  always @(posedge clk)
    if (rst) begin a_r <= 0; b_r <= 0; acc <= 0; end
    else begin a_r <= a; b_r <= b; acc <= acc + p; end
endmodule
