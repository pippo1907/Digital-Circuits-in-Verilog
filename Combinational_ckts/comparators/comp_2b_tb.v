`timescale 10ns/1ns

module comp_2b_tb;

reg [0:1]A , B;
wire G, E, L;

comp_2b uut(
    .A(A),
    .B(B),
    .G(G),
    .E(E),
    .L(L)
);

initial begin
    $dumpfile("comp_2b.vcd");
    $dumpvars(0 , comp_2b_tb);
    for(integer i = 0 ; i<16 ; i++)
    begin
        {A,B} = i;
        #5;
        $display("A = %b , B = %b , G = %b , L = %b , E = %b" , A , B , G , L , E);
    end
    $finish;
end
endmodule