module mac_p(input clk, rst, input [15:0] a, b, output reg [39:0] acc);
  reg [15:0] a_r, b_r;
  reg [31:0] p_r;
  always @(posedge clk)
    if (rst) begin a_r <= 0; b_r <= 0; p_r <= 0; acc <= 0; end
    else begin a_r <= a; b_r <= b; p_r <= a_r * b_r; acc <= acc + p_r; end
endmodule
