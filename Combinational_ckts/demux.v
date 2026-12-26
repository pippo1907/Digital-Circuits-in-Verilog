module demux(in , sel , out) // creating a 1x4 demultiplexer
    input in;
    input [0:1]sel;
    output [0:3]out;
    assign out[sel] = in;
endmodule