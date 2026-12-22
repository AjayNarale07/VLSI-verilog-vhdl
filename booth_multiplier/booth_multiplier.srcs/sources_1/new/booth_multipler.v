
module booth_multiplier(
    input signed [3:0] A,
    input signed [3:0] B,
    output reg signed [7:0] P
);

reg signed [4:0] acc;
reg signed [4:0] m;
reg [3:0] q;
reg q1;
reg signed [9:0] temp;
integer i;

always @(*) begin
    acc = 5'b0;
    m = {A[3], A};
    q = B;
    q1 = 1'b0;
    temp = 10'b0;

    for (i = 0; i < 4; i = i + 1) begin
        case ({q[0], q1})
            2'b01: acc = acc + m;
            2'b10: acc = acc - m;
            default: acc = acc;
        endcase

        temp = {acc, q, q1};
        temp = temp >>> 1;
        acc = temp[9:5];
        q = temp[4:1];
        q1 = temp[0];
    end

    P = {acc[3:0], q};
end

endmodule
