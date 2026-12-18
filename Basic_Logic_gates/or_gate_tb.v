`timescale 10ns/1ns

module or_gate_tb;
reg a, b ;
wire y;
or_gate dut (a , b ,y);

initial begin
    $dumpfile("Or_gate.vcd");
    $dumpvars(0, or_gate_tb);
    $monitor ( $time , " a = %b , b = %b , y = %b  " , a , b , y);
    a = 0 ; b = 0;
    #1 a= 0 ; b = 1;
    #1 a = 1 ; b = 0;
    #1 a = 1 ; b = 1;
    #1 ;
    $finish;

end
endmodule
 