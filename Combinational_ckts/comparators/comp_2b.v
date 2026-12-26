// ww are going to code a 2 bit comparator 
// the major idea behind this code is using a bit comparator to get a 2 bit comparator 
// each block would have input E and G , Ai and Bi bit
// would return E_next and G_next which would be used by the next comparator block 

module comp_block(A, B , Ein , Gin , Enext , Gnext);
input A, B, Ein, Gin;
output Enext, Gnext;
assign Enext = (A~^B)&Ein;
assign Gnext = A&(~B) | (A~^B)&Gin;
endmodule

module comp_2b(A , B , G , E , L);
input [0:1]A , B;
output G , E, L;
wire e1 , g1 ;
comp_block c0(A[0] , B[0] , 1'b1, 1'b0 , e1 , g1);
comp_block c1(A[1] , B[1] , e1 , g1 , E, G);
assign L = ~(E|G);
endmodule