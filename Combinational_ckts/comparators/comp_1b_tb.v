`timescale 10ns/1ns

module comp_1b_tb;

reg a , b ;
wire a_gr_b , b_gr_a , a_eq_b;

comp_1b uut(
    .a(a),
    .b(b),
    .a_gr_b(a_gr_b),
    .b_gr_a(b_gr_a),
    .a_eq_b(a_eq_b)
);

initial begin 
    $dumpfile("comp_1b.vcd");
    $dumpvars(0 , comp_1b_tb);
    for(integer i = 0 ; i< 4 ; i++)
    begin
        {a , b } = i;
        #5;
        $display("  A = %b |   B = %b   | A>B = %b |   A=B = %b | A<B = %b   " , a , b , a_gr_b , a_eq_b , b_gr_a);
    end
$finish;
end
endmodule