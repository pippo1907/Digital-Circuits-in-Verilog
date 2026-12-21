`timescale 1ns/1ps

module mux4x1_tb;
reg [3:0]in; 
reg [1:0]sel;
wire out;

mux4x1 uut (
    .in(in),
    .sel(sel),
    .out(out)
);

initial begin
    $dumpfile("mux.vcd");
    $dumpvars(0 , mux4x1_tb);
    $monitor("time = %0t, in = %b , sel = %b , out = %b" , $time , in , sel , out);
    for(integer i = 0 ; i<16 ; i++) begin
        for(integer j = 0 ; j<4 ; j++) begin
            in = i;
            sel = j;
            #10;
        end
    end
    $finish;
end
endmodule