module full_sub(input a , input b , input bin , output diff , output borrow)
    assign diff = a^b^bin;
    assign borrow = (~a)&b | (bin&(~(a^b)));
endmodule