module comparator(
    input [4:0]clock_hour,
    input [5:0]clock_min,
    input [4:0]alarm_hour,
    input [5:0]alarm_min,
    output reg alarm
);
always@(*)
begin
    if((clock_hour == alarm_hour) && (clock_min == alarm_min))
    alarm=1'b1;
    else
    alarm=1'b0;
end
endmodule