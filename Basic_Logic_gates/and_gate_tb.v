`timescale 10ns/1ns

module and_gate_tb;

reg a , b;
wire y;

and_gate dut ( a , b , y );

initial begin 

    $dumpfile("and_gate.vcd");
    $dumpvars(0, and_gate_tb);

    $monitor($time," a = %b , b = %b , y = %b " , a , b , y);
    a = 0 ; b = 0;
    #1 a = 0 ; b = 1;
    #1 a = 1 ; b = 0;
    #1 a = 1 ; b = 1;
    #1 ;
    $finish;

end
endmodule
