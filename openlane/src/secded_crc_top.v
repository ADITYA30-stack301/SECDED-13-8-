module secded_crc_top(
  input  [7:0]  enc_data,
  output [12:0] enc_code,
  input  [12:0] dec_code_in,
  output [7:0]  dec_data_out,
  output        dec_corrected,
  output        dec_uncorrectable,
  input  [7:0]  crc_in,
  input  [7:0]  crc_data,
  output [7:0]  crc_out
);
  secded_enc u_enc (.data(enc_data), .code(enc_code));
  secded_dec u_dec (.code_in(dec_code_in), .data_out(dec_data_out),
                    .corrected(dec_corrected), .uncorrectable(dec_uncorrectable));
  crc_8      u_crc (.crc_in(crc_in), .data(crc_data), .crc_out(crc_out));
endmodule
