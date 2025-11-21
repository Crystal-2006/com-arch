/* Copyright (C) 2017 Daniel Page <csdsp@bristol.ac.uk>
 *
 * Use of this source code is restricted per the CC BY-NC-ND license, a copy of 
 * which can be found via http://creativecommons.org (and should be included as 
 * LICENSE.txt within the associated archive or repository).
 */

module clr_28bit( output wire [ 27 : 0 ] r,
                   input wire [ 27 : 0 ] x,
                   input wire [  3 : 0 ] y );

  // Stage 1: complete this module implementation

  wire [27:0] rotate1;
  assign rotate1 = {x[26:0],x[27]};

  wire [27:0] rotate2;
  assign rotate2 ={x[25:0],x[27:26]};

  wire y0 = y[0];
  wire y1 = y[1];
  wire y2 = y[2];
  wire y3 = y[3];

  wire zero = (!y3 && !y2 && !y1 && !y0);
  wire one = (!y3 && !y2 && !y1 && y0);
  wire eight = (y3 && !y2 && !y1 && !y0);
  wire fifteen = (y3 && y2 && y1 && y0);

  wire rotateone = zero || one||eight||fifteen ;

  assign r =(rotateone?rotate1 : rotate2);

endmodule
