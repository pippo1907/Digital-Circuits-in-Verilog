//Priority encoder is a type of encoder where it picks the most active bit and outputs its numbers in binary 
module prior_enc(in , out , v)
    input [0:3]in; //i[0] - lowest priority and i[3] as highest priority
    output reg [0:1]out; // it stores the position of the highest priority digit
    output v;
    assign v = |in;
    always@(*)
    begin
        if(v == 1)
        begin
        out[0] = in[3]|(in[1]&(~in[2]));
        out[1] = in[2]|in[3];
        end
        else
        out = 2'bxx; // when v = 0  doesnt matter whatever the value be 
    end
endmodule