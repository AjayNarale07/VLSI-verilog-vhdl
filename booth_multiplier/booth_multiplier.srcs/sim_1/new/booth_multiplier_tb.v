
`timescale 1ns/1ps

module tb_booth_multiplier;

reg signed [3:0] A, B;
wire signed [7:0] P;
integer errors;

booth_multiplier uut (
    .A(A),
    .B(B),
    .P(P)
);

task check;
    input signed [3:0] x;
    input signed [3:0] y;
    input signed [7:0] expected;
    begin
        A = x;
        B = y;
        #10;
        if (P !== expected) begin
            $display("FAIL: A=%0d B=%0d P=%0d Expected=%0d", A, B, P, expected);
            errors = errors + 1;
        end
        else begin
            $display("PASS: A=%0d B=%0d P=%0d", A, B, P);
        end
    end
endtask

initial begin
    errors = 0;

    check(3, 2, 6);
    check(4, 3, 12);
    check(-3, 2, -6);
    check(3, -2, -6);
    check(-3, -2, 6);
    check(7, 7, 49);
    check(-8, 1, -8);
    check(-8, -1, 8);
    check(0, 5, 0);
    check(5, 0, 0);
    check(7, -8, -56);
    check(-8, -8, 64);

    if (errors == 0)
        $display("ALL TEST CASES PASSED");
    else
        $display("FAILED TEST CASES = %0d", errors);

    $finish;
end

endmodule
