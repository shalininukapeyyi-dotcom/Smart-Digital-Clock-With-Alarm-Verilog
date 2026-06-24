module alarm_register(
    input [4:0]hour_in,
    input [5:0]min_in,
    input set_alarm,
    input rst,
    output reg [4:0]alarm_hour,
    output reg [5:0]alarm_min
);
always@(posedge set_alarm or posedge rst)
begin
    if(rst)
    begin
        alarm_hour<=0;
        alarm_min<=0;
    end
    else
    begin
        alarm_hour<=hour_in;
        alarm_min<=min_in;
    end
end
endmodule