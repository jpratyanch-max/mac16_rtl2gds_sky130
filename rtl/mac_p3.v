module mac_p3(input clk, rst, input [15:0] a, b, output reg [39:0] acc);
  reg [15:0] a_r, b_r;
  reg [23:0] lo_r, hi_r;
  reg [31:0] p_r;
  always @(posedge clk)
    if (rst) begin a_r <= 0; b_r <= 0; lo_r <= 0; hi_r <= 0; p_r <= 0; acc <= 0; end
    else begin
      a_r  <= a;  b_r <= b;
      lo_r <= a_r * b_r[7:0];
      hi_r <= a_r * b_r[15:8];
      p_r  <= lo_r + (hi_r << 8);
      acc  <= acc + p_r;
    end
endmodule
