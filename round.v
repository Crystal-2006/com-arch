/* Copyright (C) 2017 Daniel Page <csdsp@bristol.ac.uk>
 *
 * Use of this source code is restricted per the CC BY-NC-ND license, a copy of 
 * which can be found via http://creativecommons.org (and should be included as 
 * LICENSE.txt within the associated archive or repository).
 */

module round( output wire [ 31 : 0 ] rl,
              output wire [ 31 : 0 ] rr,
               input wire [ 31 : 0 ] xl,
               input wire [ 31 : 0 ] xr,
               input wire [ 47 : 0 ] k );

  // Stage 1: complete this module implementation

  wire [47:0] expand ;
  perm_E expansion (
    .x(xr),
    .r(expand)
  );

  wire[47:0] xored = expand ^ k ;

  wire [5:0] s0_in, s1_in, s2_in, s3_in;
  wire [5:0] s4_in, s5_in, s6_in, s7_in ;
  split_1 splitapart(
    .x(xored),
    .r7(s7_in),
    .r6(s6_in),
    .r5(s5_in),
    .r4(s4_in),
    .r3(s3_in),
    .r2(s2_in),
    .r1(s1_in),
    .r0(s0_in)

  );

  wire [3:0] s0_out, s1_out, s2_out, s3_out;
  wire [3:0] s4_out, s5_out, s6_out, s7_out;

  sbox_0 u_s0 (.x(s0_in), .r(s0_out));
  sbox_1 u_s1 (.x(s1_in), .r(s1_out));
  sbox_2 u_s2 (.x(s2_in), .r(s2_out));
  sbox_3 u_s3 (.x(s3_in), .r(s3_out));
  sbox_4 u_s4 (.x(s4_in), .r(s4_out));
  sbox_5 u_s5 (.x(s5_in), .r(s5_out));
  sbox_6 u_s6 (.x(s6_in), .r(s6_out));
  sbox_7 u_s7 (.x(s7_in), .r(s7_out));

wire [31:0] merged;

merge_1 merging(
  .x7 (s7_out),
  .x6 (s6_out),
  .x5 (s5_out),
  .x4 (s4_out),
  .x3 (s3_out),
  .x2 (s2_out),
  .x1 (s1_out),
  .x0 (s0_out),
  .r(merged)
  


);

wire [31:0] p_out;
perm_P premutation(
  .x(merged),
  .r(p_out)
);



assign rr = xl ^ p_out;
assign rl = xr ;


endmodule
