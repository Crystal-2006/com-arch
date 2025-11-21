/* Copyright (C) 2017 Daniel Page <csdsp@bristol.ac.uk>
 *
 * Use of this source code is restricted per the CC BY-NC-ND license, a copy of 
 * which can be found via http://creativecommons.org (and should be included as 
 * LICENSE.txt within the associated archive or repository).
 */

module key_schedule( output wire [ 55 : 0 ] r,
                     output wire [ 47 : 0 ] k,
                      input wire [ 55 : 0 ] x,
                      input wire [  3 : 0 ] i );

  // Stage 1: complete this module implementation

  wire [27:0] left ;
  wire[27:0] right;

  split_0 splitapart(
    .x(x),
    .r1(left),
    .r0(right)
  );
wire [27:0] left_i ;
wire [27:0] right_i;

  clr_28bit rot_left(
    .x(left),
    .y(i),
    .r(left_i)
  );

  clr_28bit rot_right(
    .x(right),
    .y(i),
    .r(right_i)
  );

  wire [55:0] merged;

  merge_0 merge(
    .x1(left_i),
    .x0(right_i),
    .r(merged)
  );

  perm_PC2 permutation(
    .x(merged),
    .r(k)
  );

  assign r = merged;

 endmodule