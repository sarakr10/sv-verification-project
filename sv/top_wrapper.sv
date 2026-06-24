
 module top_wrapper (
  input  iRST,
  input  iCLK,
  input  iOPEN,
  input [7:0] iBUTTONS,
  output [1:0] oFLOOR,
  output  oDOOR_OPEN
);

  // Instantiate design for testing top
   top top_inst (
    .iRST(iRST),
    .iCLK(iCLK),
    .iOPEN(iOPEN),
    .iBUTTONS(iBUTTONS),
    .oFLOOR(oFLOOR),
    .oDOOR_OPEN(oDOOR_OPEN)
  );

endmodule
