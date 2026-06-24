module minutes(
    input carry_sec,
    input rst,
    output reg [5:0] min,
    output reg carry
);
always@(posedge carry_sec or posedge rst)
begin
    if(rst)
    begin
        min<=0;
        carry<=0;
    end
    else
    begin
    if(min==59)
    begin
    min<=0;
    carry<=1;  
    end
    else
    begin
        min<=min+1;
        carry<=0;
    end
    end
end
endmodule
   