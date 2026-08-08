module MUX_TX(
input [1:0] mux_sel,
input ser_data,par_bit,
output reg TX_OUT
);

always @(*)
begin
  TX_OUT=1'b1;
  case(mux_sel)
    2'b00:begin
      TX_OUT=1'b0;
    end
    2'b01:begin
      TX_OUT=1'b1;
    end
    2'b10:begin
      TX_OUT=ser_data;
    end
    2'b11:begin
      TX_OUT=par_bit;
    end
    endcase
end
endmodule