module gate (input a , input b , output y);
assign y = ~(a&b); // performs the NAND operation on a and b and assigns the result to y
endmodule
