`timescale 10ns/1ns

module testbench;
reg a , b ;
wire y;
gate dut(a, b , y);
initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0 , testbench);
    $monitor($time , " a = %b , b = %b , y =%b " , a , b , y);
    a=0; b= 0;
    #10 a=0; b =1;
    #10 a=1; b =0;
    #10 a=1; b =1;
    #10
    $finish;
end 
endmodule
