`timescale 1ns/1ps

module testbench_fa;
reg a , b , cin;
wire sum , carry;

full_adder uut(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .carry(carry)
);

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0 , testbench_fa);
    $monitor($time , " a = %b , b = %b , cin = %b , sum = %b , carry = %b " , a , b , cin , sum , carry);
    a=0 ; b = 0 ; cin =0;
    #5 a=0 ; b = 0 ; cin =1;
    #5 a=0 ; b = 1 ; cin =0;
    #5 a=0 ; b = 1 ; cin =1;
    #5 a=1 ; b = 0 ; cin =0;
    #5 a=1 ; b = 0 ; cin =1;
    #5 a=1 ; b = 1 ; cin =0;
    #5 a=1 ; b = 1 ; cin =1;
    #5
    $finish;
end
endmodule
