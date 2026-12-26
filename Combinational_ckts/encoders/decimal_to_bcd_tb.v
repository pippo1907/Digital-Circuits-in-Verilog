
module decimal_to_bcd_tb;

    reg [0:9] d;
    wire [0:3] bcd;

    integer i;
    integer errors;

    decimal_to_bcd_enc uut (
        .d(d),
        .bcd(bcd)
    );

    initial begin
        $dumpfile("decimal_bcd.vcd");
        $dumpvars(0, decimal_to_bcd_tb);

        errors = 0;
        d = 10'b0000000000;

        for (i = 0; i < 10; i = i + 1) begin

            d = 10'b0000000000;
            d[i] = 1'b1;

            #10;

            if (bcd === i[3:0]) begin
                $display("PASS: Input D%0d | BCD = %b", i, bcd);
            end
            else begin
                $display("FAIL: Input D%0d | Expected = %04b | Got = %b",
                         i, i, bcd);
                errors = errors + 1;
            end

        end
        $finish;
    end

endmodule
