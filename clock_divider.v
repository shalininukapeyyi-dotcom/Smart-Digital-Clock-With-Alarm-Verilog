module clock_divider #(parameter DIV = 5)(
    input clk,
    input rst,
    output reg tick
);
integer count;
always@(posedge clk or posedge rst)
begin
    if(rst)
    begin
    count<=0;
    tick<=0;
end
else
begin
    if(count == DIV-1)
    begin
        count<=0;
        tick<=1;
    end
    else
    begin
        count<=count+1;
        tick<=0;
    end
end
end
endmodule
