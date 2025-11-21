/* Copyright (C) 2017 Daniel Page <csdsp@bristol.ac.uk>
 *
 * Use of this source code is restricted per the CC BY-NC-ND license, a copy of 
 * which can be found via http://creativecommons.org (and should be included as 
 * LICENSE.txt within the associated archive or repository).
 */

`include "params.h"

module encrypt_comb(  input wire [ `N_K - 1 : 0 ]   k,   //  input    data: cipher key
                      input wire [ `N_B - 1 : 0 ]   m,   //  input    data:  plaintext message
                     output wire [ `N_B - 1 : 0 ]   c ); // output    data: ciphertext message

  // Stage 2: complete this module implementation

  wire [55:0] initialstate;
  perm_PC1 permutationpc1(
    .x(k),
    .r(initialstate)
  );

  wire[55:0] key_state1,key_state2,key_state3,key_state4;
  wire[55:0] key_state5,key_state6,key_state7,key_state8;
  wire[55:0] key_state9,key_state10,key_state11,key_state12;
  wire[55:0] key_state13,key_state14,key_state15,key_state16;

 wire[47:0] sub_key0,sub_key1,sub_key2,sub_key3;
 wire[47:0] sub_key4,sub_key5,sub_key6,sub_key7;
 wire[47:0] sub_key8,sub_key9,sub_key10,sub_key11;
 wire[47:0] sub_key12,sub_key13,sub_key14,sub_key15;

 key_schedule ks0 (.x(initialstate), .i(4'd0), .r(key_state1) , .k(sub_key0)) ;
 key_schedule ks1 (.x(key_state1), .i(4'd1), .r(key_state2) , .k(sub_key1)) ;
 key_schedule ks2 (.x(key_state2), .i(4'd2), .r(key_state3) , .k(sub_key2)) ;
 key_schedule ks3 (.x(key_state3), .i(4'd3), .r(key_state4) , .k(sub_key3)) ;
 key_schedule ks4 (.x(key_state4), .i(4'd4), .r(key_state5) , .k(sub_key4)) ;
 key_schedule ks5 (.x(key_state5), .i(4'd5), .r(key_state6) , .k(sub_key5)) ;
 key_schedule ks6 (.x(key_state6), .i(4'd6), .r(key_state7) , .k(sub_key6)) ;
 key_schedule ks7 (.x(key_state7), .i(4'd7), .r(key_state8) , .k(sub_key7)) ;
 key_schedule ks8 (.x(key_state8), .i(4'd8), .r(key_state9) , .k(sub_key8)) ;
 key_schedule ks9 (.x(key_state9), .i(4'd9), .r(key_state10) , .k(sub_key9)) ;
 key_schedule ks10 (.x(key_state10), .i(4'd10), .r(key_state11) , .k(sub_key10)) ;
 key_schedule ks11 (.x(key_state11), .i(4'd11), .r(key_state12) , .k(sub_key11)) ;
 key_schedule ks12 (.x(key_state12), .i(4'd12), .r(key_state13) , .k(sub_key12)) ;
 key_schedule ks13 (.x(key_state13), .i(4'd13), .r(key_state14) , .k(sub_key13)) ;
 key_schedule ks14 (.x(key_state14), .i(4'd14), .r(key_state15) , .k(sub_key14)) ;
 key_schedule ks15 (.x(key_state15), .i(4'd15), .r(key_state16) , .k(sub_key15)) ;

wire [63:0] ip_out;
perm_IP permutationIP (
  .x(m) ,
  .r(ip_out)
);

wire[31:0] L0, R0;
split_2 splitintoinitial (
  .x(ip_out),
  .r1(L0),
  .r0(R0)
);


wire [31:0] L1, R1;
wire [31:0] L2, R2;
wire [31:0] L3, R3;
wire [31:0] L4, R4;
wire [31:0] L5, R5;
wire [31:0] L6, R6;
wire [31:0] L7, R7;
wire [31:0] L8, R8;
wire [31:0] L9, R9;
wire [31:0] L10, R10;
wire [31:0] L11, R11;
wire [31:0] L12, R12;
wire [31:0] L13, R13;
wire [31:0] L14, R14;
wire [31:0] L15, R15;
wire [31:0] L16, R16;

round r0(.xl(L0), .xr(R0), .k(sub_key0), .rl(L1), .rr(R1));
round r1(.xl(L1), .xr(R1), .k(sub_key1), .rl(L2), .rr(R2));
round r2(.xl(L2), .xr(R2), .k(sub_key2), .rl(L3), .rr(R3));
round r3(.xl(L3), .xr(R3), .k(sub_key3), .rl(L4), .rr(R4));
round r4(.xl(L4), .xr(R4), .k(sub_key4), .rl(L5), .rr(R5));
round r5(.xl(L5), .xr(R5), .k(sub_key5), .rl(L6), .rr(R6));
round r6(.xl(L6), .xr(R6), .k(sub_key6), .rl(L7), .rr(R7));
round r7(.xl(L7), .xr(R7), .k(sub_key7), .rl(L8), .rr(R8));
round r8(.xl(L8), .xr(R8), .k(sub_key8), .rl(L9), .rr(R9));
round r9(.xl(L9), .xr(R9), .k(sub_key9), .rl(L10), .rr(R10));
round r10(.xl(L10), .xr(R10), .k(sub_key10), .rl(L11), .rr(R11));
round r11(.xl(L11), .xr(R11), .k(sub_key11), .rl(L12), .rr(R12));
round r12(.xl(L12), .xr(R12), .k(sub_key12), .rl(L13), .rr(R13));
round r13(.xl(L13), .xr(R13), .k(sub_key13), .rl(L14), .rr(R14));
round r14(.xl(L14), .xr(R14), .k(sub_key14), .rl(L15), .rr(R15));
round r15(.xl(L15), .xr(R15), .k(sub_key15), .rl(L16), .rr(R16));


wire[63:0] applyfp;

merge_2 merging(
  .x1(R16),
  .x0(L16),
  .r(applyfp)
);

perm_FP fping(
.x(applyfp),
.r(c)
);

endmodule
