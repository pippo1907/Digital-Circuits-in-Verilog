module comp_1b(a , b , a_gr_b , b_gr_a ,a_eq_b);
input a , b;
output a_gr_b , b_gr_a , a_eq_b; // a_gr_b gives 1 when a is greater than b 
// a_eq_b returns 1 when a=b
assign a_gr_b = a&(~b);
assign b_gr_a = (~a)&b;
assign a_eq_b = ~(a^b);
endmodule