module octal_to_binary_enc(oc , bin);
input [0:7] oc;
output [2:0]bin;
assign bin[2] = oc[4]|oc[5]|oc[6]|oc[7];
assign bin[1] = oc[2]|oc[3]|oc[6]|oc[7];
assign bin[0] = oc[1]|oc[3]|oc[5]|oc[7];
endmodule