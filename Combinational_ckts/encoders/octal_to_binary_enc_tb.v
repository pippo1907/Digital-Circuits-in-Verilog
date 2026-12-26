`timescale 10ns/1ns

module octal_to_binary_enc_tb;

reg [0:7] oc;
wire [2:0] bin;

octal_to_binary_enc uut(
    .oc(oc),
    .bin(bin)
);

initial begin
    $dumpfile("octal_to_binary_enc.vcd");
    $dumpvars(0 , octal_to_binary_enc_tb);

    for(integer i = 0 ; i<8 ; i++) begin
        oc = 8'o00;
        oc[i] = 1'b1;
        #1;

        if(bin === i[2:0])
            $display("PASS: INPUT octal : %0d  | binary : %b " , i , bin );
        else
            $display("FAIL: INPUT OCTAL : %0d | bianry : %b " , i , bin);
    end
    $finish;
end
endmodule