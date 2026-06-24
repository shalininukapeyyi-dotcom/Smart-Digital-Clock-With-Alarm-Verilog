module tb;
reg clk;
reg rst;
reg din;
reg set_alarm_btn;
reg [4:0]alarm_hour_in;
reg [5:0]alarm_min_in;
wire alarm;
top_module dut(.clk(clk),.rst(rst),.din(din),.set_alarm_btn(set_alarm_btn),.alarm_hour_in(alarm_hour_in),.alarm_min_in(alarm_min_in),.alarm(alarm));
always #5 clk = ~clk;
initial begin
    $dumpfile("clock.vcd");
    $dumpvars(0,tb);
end
   initial begin
    clk = 0;
    rst = 1;
    din = 0;
    set_alarm_btn = 0;
    alarm_hour_in = 5'd0;
    alarm_min_in = 6'd1;

    #20;
    rst = 0;

    din = 1; #10;
    din = 0; #10;
    din = 1; #10;
    din = 1; #10;

    set_alarm_btn = 1;
    #20;
    set_alarm_btn = 0;

    din = 0;

    #25000;
    $finish;
end
initial
begin
    $monitor("Time=%0t | Hr=%0d | Min=%0d | Sec=%0d | Unlock=%b | Alarm=%b",$time,dut.hour,dut.min,dut.sec,dut.unlock,alarm);
end
endmodule