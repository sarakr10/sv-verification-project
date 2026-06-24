import pack::*;

`include "svunit_defines.svh"
`include "top_tb_wrapper.sv"

module top_tb_wrapper_unit_test;
   import svunit_pkg::svunit_testcase;

   string name = "top_tb_wrapper_ut";;
   svunit_testcase svunit_ut;

   tstate sSTATE, sNEXT_STATE;

   localparam iCLK_period = 10;

   // I/O signals from top_tb (observed/wired to TB internal signals)
   wire sRST;
   wire sCLK;
   wire sOPEN;
   wire [7:0] sBUTTONS;
   wire [1:0] sFLOOR;
   wire sDOOR_OPEN;

   // Internal DUT signals (exposed through top_tb_inst.uut)
   reg [1:0] sNEW_REQ;
   reg [1:0] sREQ;
   reg [1:0] sCUR;
   reg [1:0] sDIR;
   reg [2:0] sCNT_OPEN;
   reg [1:0] sCNT_CLOSING;
   reg sTC_OPEN;
   reg sTC_CLOSE;

   top_tb_wrapper my_top_tb_wrapper(.*);

   // Map I/O signals from top_tb_inst
   assign sRST = my_top_tb_wrapper.top_tb_inst.sRST;
   assign sCLK = my_top_tb_wrapper.top_tb_inst.sCLK;
   assign sOPEN = my_top_tb_wrapper.top_tb_inst.sOPEN;
   assign sBUTTONS = my_top_tb_wrapper.top_tb_inst.sBUTTONS;
   assign sFLOOR = my_top_tb_wrapper.top_tb_inst.sFLOOR;
   assign sDOOR_OPEN = my_top_tb_wrapper.top_tb_inst.sDOOR_OPEN;

   // Map internal DUT signals (inside uut)
   assign sNEW_REQ = my_top_tb_wrapper.top_tb_inst.uut.sNEW_REQ;
   assign sREQ = my_top_tb_wrapper.top_tb_inst.uut.sREQ;
   assign sCUR = my_top_tb_wrapper.top_tb_inst.uut.sCUR;
   assign sDIR = my_top_tb_wrapper.top_tb_inst.uut.sDIR;
   assign sCNT_OPEN = my_top_tb_wrapper.top_tb_inst.uut.sCNT_OPEN;
   assign sCNT_CLOSING = my_top_tb_wrapper.top_tb_inst.uut.sCNT_CLOSING;
   assign sTC_OPEN = my_top_tb_wrapper.top_tb_inst.uut.sTC_OPEN;
   assign sTC_CLOSE = my_top_tb_wrapper.top_tb_inst.uut.sTC_CLOSE;
   assign sSTATE = tstate'(my_top_tb_wrapper.top_tb_inst.uut.sstate);
   assign sNEXT_STATE = tstate'(my_top_tb_wrapper.top_tb_inst.uut.snext_state);

   `include "top_tb_assertions_incl.sv"

   function void build();
       svunit_ut = new(name);
   endfunction

   task setup();
       svunit_ut.setup();
   endtask

   task teardown();
       svunit_ut.teardown();
   endtask

   `SVUNIT_TESTS_BEGIN
       `SVTEST(TESTIRANJE_SIGNALA_TB)
           $assertvacuousoff(0);
           #(1000 * iCLK_period);
       `SVTEST_END
   `SVUNIT_TESTS_END

endmodule
