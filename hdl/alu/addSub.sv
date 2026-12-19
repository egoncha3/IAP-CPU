`default_nettype none
module tempate #(
  parameter WIDTH = 32;
  )
  (
    input wire clk,
    input wire rst,
    input wire isSub,
    input wire [WIDTH - 1:0] val1,
    input wire [WIDTH - 1:0] val2,
    output logic result
  )

  assign val2_modified = isSub? ~val2 + 1'b1 : val2;

  always_ff @ (posedge clk) begin 
    if(rst) begin 
      result <= 0;
    end else begin 
      result <= val1 + val2_modified;
    end
  end

  //This is the koggle stone 
  struct logic [1:0] {KILL, GENERATE, PROPAGATE}


endmodule 
`default_nettype wire
