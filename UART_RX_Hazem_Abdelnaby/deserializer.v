module desrializer(
input sampled_data,deser_en,edge_cnt_done,
input CLK,RST,
output reg [0:7] P_DATA
);
reg [0:7] DATA;
reg [0:3] Counter;
reg Counter_done;

always@(posedge CLK or negedge RST)
begin
  if(!RST)
    begin
      DATA<=8'b0;
      Counter<=4'b0;
      Counter_done<=1'b0;
    end
  else if(deser_en&&edge_cnt_done)
    begin
      DATA<={sampled_data, DATA[0:6]};
      if(Counter==4'd7)
        begin
          Counter_done<=1'b1;
          Counter<=4'b0;
        end
      else
      begin
        Counter_done<=1'b0;
        Counter<=Counter+1'b1;
      end
    end  
  else
    begin
      Counter_done<=1'b0;
    end
end


always @(posedge CLK or negedge RST)
begin
  if(!RST)
    begin
      P_DATA<=8'b0;
    end
  else
    begin
      if(Counter_done==1'b1)
        begin
          P_DATA[7]<=DATA[0];
          P_DATA[6]<=DATA[1];
          P_DATA[5]<=DATA[2];
          P_DATA[4]<=DATA[3];
          P_DATA[3]<=DATA[4];
          P_DATA[2]<=DATA[5];
          P_DATA[1]<=DATA[6];
          P_DATA[0]<=DATA[7]; 
        end
    end
end
endmodule



