`default_nettype none
module shift #(
  parameter WIDTH = 32
  )
  (
    input wire clk,
    input wire rst,
    input wire [WIDTH - 1:0] val1, 
    input wire [WIDTH - 1:0]val2, 
    //bit 0 is flag for left(1)/right(0)
    //bit 1 is flag for arithmetic(1)/logical(0) (only for right shift)
    input wire [1:0] instruction_type,
    output logic [WIDTH - 1:0] out
  );

  always_ff @(posedge clk) begin 
    if(rst) begin 
      out <= 0;
    end else begin 
      casez(instruction_type)
        // shift right, logical
        2'b00: out <= val1 >> val2;
        //shift left
        2'b?1: out <= val1 << val2;
        //shift right, arithmetic
        2'b10: out <= $signed(val1) >>> val2;
      endcase
    end
  end

endmodule 
`default_nettype wire
