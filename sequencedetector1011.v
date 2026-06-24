module sequencedetector1011(
    input clk,
    input rst,
    input din,
    output reg unlock
);
parameter s0=2'b00;
parameter s1=2'b01;
parameter s2=2'b10;
parameter s3=2'b11;
reg [1:0] state,next_state;
always@(posedge clk or posedge rst)
begin
    if(rst)
    state<=s0;
    else
    state<=next_state;
end
always@(*)
begin
    case(state)
    s0:begin
        if(din)
        next_state=s1;
        else
        next_state=s0;
    end
    s1:begin
        if(!din)
        next_state =s2;
        else
        next_state =s1;
    end
    s2:begin
        if(din)
        next_state =s3;
        else
        next_state =s0;
    end
    s3:begin
        if(din)
        next_state =s1;
        else
        next_state =s2;
    end
    default:
    next_state = s0;
    endcase
end
always@(*)
begin
    if(state == s3 && din == 1'b1)
    unlock = 1'b1;
    else
    unlock = 1'b0;
end
endmodule