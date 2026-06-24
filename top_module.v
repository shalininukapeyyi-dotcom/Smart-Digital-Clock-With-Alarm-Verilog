module top_module(
    input clk,
    input rst,
    input din,
    input set_alarm_btn,
    input [4:0]alarm_hour_in,
    input [5:0]alarm_min_in,
    output alarm
);
wire tick;
wire carry_sec;
wire carry_min;
wire [5:0] sec;
wire [5:0] min;
wire [4:0] hour;
wire [4:0]alarm_hour;
wire [5:0]alarm_min;
wire unlock;
clock_divider cd(.clk(clk),.rst(rst),.tick(tick));
seconds sec_counter(.tick(tick),.rst(rst),.sec(sec),.carry(carry_sec));
minutes min_counter(.carry_sec(carry_sec),.rst(rst),.min(min),.carry(carry_min));
hours hr_counter(.carry_min(carry_min),.rst(rst),.hours(hour),.carry());
sequencedetector1011 sd(.clk(clk),.rst(rst),.din(din),.unlock(unlock));
alarm_register ar(.hour_in(alarm_hour_in),.min_in(alarm_min_in),.set_alarm(set_alarm_btn),.rst(rst),.alarm_hour(alarm_hour),.alarm_min(alarm_min));
comparator cmp(.clock_hour(hour),.clock_min(min),.alarm_hour(alarm_hour),.alarm_min(alarm_min),.alarm(alarm));
endmodule

