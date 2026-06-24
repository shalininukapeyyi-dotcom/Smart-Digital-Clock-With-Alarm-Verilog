module hours(
    input carry_min,
    input rst,
    output reg [4:0] hours,
    output reg carry
);
always@(posedge carry_min or posedge rst)
begin
    if(rst)
    begin
    hours<=0;
    carry<=0;
end
else
begin
    if(hours==23)
    begin
    hours<=0;
    carry<=1;
    end
    else
    begin
        hours<=hours+1;
        carry<=0;
    end
end
end
endmodule