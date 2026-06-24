//List of signals with asynchronous reset active high iRST. 
//reset_synchronous     :   FALSE; or TRUE;
//reset_level           :   HI; or LOW;
//reset_related_pts     :   1.0;
//reset_related_signal      sSTATE          :   5 DFF; tSTATE;
//reset_related_signal      sCUR            :   2 DFF; std_logic_vector(1 downto 0);
//reset_related_signal      sCNT_OPEN       :   3 DFF; std_logic_vector(2 downto 0);
//reset_related_signal      sCNT_CLOSING    :   2 DFF; std_logic_vector(1 downto 0);
//reset_related_signal      sREQ            :   2 DFF; std_logic_vector(1 downto 0); 

    //STRENGTH: ADVANCED;  // STRENGTH: BASIC; // STRENGTH: UNIQUE; 
    //"CRITERION: TRUE>0 FALSE=0;" //"CRITERION: TRUE>0;" 


////////////////// sNEXT_STATE  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

string str_ASSERT_sNEXT_STATE = {
  "ARRAY_NAME: ASSERT_sNEXT_STATE;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 0.5;",
  "STRENGTH: UNIQUE;",
  "CRITERION: TRUE>0;",
  "DISPLAY: When sNEXT_STATE changes, sSTATE becomes sNEXT_STATE in the next clock cycle;",
  "OUTCOME:"
};
///////////////////// FSM //////////////////////////////////////////////////////////////////////////////////////



string str_ASSERT_sSTATE_IDLE_TO_MOVE_DOWN = {
  "ARRAY_NAME: ASSERT_sSTATE;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 3.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sSTATE: IDLE to MOVING_DOWN ;;",
  "OUTCOME:"
};

string str_ASSERT_sSTATE_IDLE_TO_MOVE_UP = {
  "ARRAY_NAME: ASSERT_sSTATE;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 3.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sSTATE: IDLE to MOVING_UP ;;",
  "OUTCOME:"
};

string str_ASSERT_sSTATE_IDLE_TO_DOOR_OPEN = {
  "ARRAY_NAME: ASSERT_sSTATE;",
  "ARRAY_INDEX: 3;",
  "ARRAY_POINTS: 3.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sSTATE: IDLE to DOOR_OPEN ;;",
  "OUTCOME:"
};

string str_ASSERT_sSTATE_MOVE_DOWN_TO_DOOR_OPEN = {
  "ARRAY_NAME: ASSERT_sSTATE;",
  "ARRAY_INDEX: 4;",
  "ARRAY_POINTS: 3.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sSTATE: MOVE_DOWN to DOOR_OPEN ;;",
  "OUTCOME:"
};

string str_ASSERT_sSTATE_MOVE_UP_TO_DOOR_OPEN = {
  "ARRAY_NAME: ASSERT_sSTATE;",
  "ARRAY_INDEX: 5;",
  "ARRAY_POINTS: 3.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sSTATE: MOVE_UP to DOOR_OPEN ;;",
  "OUTCOME:"
};

string str_ASSERT_sSTATE_DOOR_OPEN_TO_CLOSING = {
  "ARRAY_NAME: ASSERT_sSTATE;",
  "ARRAY_INDEX: 6;",
  "ARRAY_POINTS: 3.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sSTATE: DOOR_OPEN to CLOSING ;;",
  "OUTCOME:"
};


string str_ASSERT_sSTATE_CLOSING_TO_DOOR_OPEN = {
  "ARRAY_NAME: ASSERT_sSTATE;",
  "ARRAY_INDEX: 7;",
  "ARRAY_POINTS: 3.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sSTATE: CLOSING to DOOR_OPEN ;;",
  "OUTCOME:"
};

string str_ASSERT_sSTATE_CLOSING_TO_IDLE = {
  "ARRAY_NAME: ASSERT_sSTATE;",
  "ARRAY_INDEX: 8;",
  "ARRAY_POINTS: 3.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sSTATE: CLOSING to IDLE ;;",
  "OUTCOME:"
};

////////////////// funkcije izlaza /////////////////////////////////////////////////


string str_ASSERT_oFLOOR = {
  "ARRAY_NAME: ASSERT_OUT;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 0.5;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: oFLOOR <= sCUR;;",
  "OUTCOME:"
};

string str_ASSERT_oDOOR_OPEN_1 = {
  "ARRAY_NAME: ASSERT_OUT;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 0.5;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: oDOOR_OPEN <= '1' when sSTATE = DOOR_OPEN;;",
  "OUTCOME:"
};

string str_ASSERT_oDOOR_OPEN_2 = {
  "ARRAY_NAME: ASSERT_OUT;",
  "ARRAY_INDEX: 3;",
  "ARRAY_POINTS: 0.5;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: oDOOR_OPEN <= '0' when sSTATE != DOOR_OPEN;;",
  "OUTCOME:"
};


///////////////////// sCUR ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

string str_ASSERT_sCUR_sREQ_1 = {
  "ARRAY_NAME: ASSERT_sCUR_sREQ;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: sCUR increments only when sCUR/=sREQ and sSTATE==MOVE_UP;",
  "OUTCOME:"
};
string str_ASSERT_sCUR_sREQ_2 = {
  "ARRAY_NAME: ASSERT_sCUR_sREQ;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: sCUR decrements only when sCUR/=sREQ and sSTATE==MOVE_DOWN;",
  "OUTCOME:"
};
string str_ASSERT_sCUR_1 = {
  "ARRAY_NAME: ASSERT_sCUR;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: UNIQUE;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: When sSTATE = MOVE_UP: sCUR <= sCUR + 1;",
  "OUTCOME:"
};

string str_ASSERT_sCUR_2 = {
  "ARRAY_NAME: ASSERT_sCUR;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: UNIQUE;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: When sSTATE = MOVE_DOWN: sCUR <= sCUR - 1;;",
  "OUTCOME:"
};

///////////////// sDIR  /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

string str_ASSERT_sDIR_1 = {
  "ARRAY_NAME: ASSERT_sDIR;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sDIR <= 00 when sNEW_REQ < sCUR;",
  "OUTCOME:"
};

string str_ASSERT_sDIR_2 = {
  "ARRAY_NAME: ASSERT_sDIR;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sDIR <= 01 when sNEW_REQ = sCUR;",
  "OUTCOME:"
};

string str_ASSERT_sDIR_3 = {
  "ARRAY_NAME: ASSERT_sDIR;",
  "ARRAY_INDEX: 3;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sDIR <= 11 when sNEW_REQ > sCUR;",
  "OUTCOME:"
};

////////////////////// sREQ ///////////////////////////////////////////////////////
string str_ASSERT_sREQ = {
  "ARRAY_NAME: ASSERT_sREQ;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: UNIQUE;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sREQ <= sNEW_REQ when iBUTTONS != 0;",
  "OUTCOME:"
};


//////////////////////// sNEW_REQ //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

string str_ASSERT_sNEW_REQ_1 = {
  "ARRAY_NAME: ASSERT_sNEW_REQ;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sNEW_REQ <= 11 when iBUTTONS = 10000000;",
  "OUTCOME:"
};

string str_ASSERT_sNEW_REQ_2 = {
  "ARRAY_NAME: ASSERT_sNEW_REQ;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sNEW_REQ <= 10 when iBUTTONS = 01000000;",
  "OUTCOME:"
};

string str_ASSERT_sNEW_REQ_3 = {
  "ARRAY_NAME: ASSERT_sNEW_REQ;",
  "ARRAY_INDEX: 3;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sNEW_REQ <= 01 when iBUTTONS = 00100000;",
  "OUTCOME:"
};

string str_ASSERT_sNEW_REQ_4 = {
  "ARRAY_NAME: ASSERT_sNEW_REQ;",
  "ARRAY_INDEX: 4;",
   "ARRAY_POINTS: 1.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sNEW_REQ <= 00 when iBUTTONS = 00010000;",
  "OUTCOME:"
};

string str_ASSERT_sNEW_REQ_5 = {
  "ARRAY_NAME: ASSERT_sNEW_REQ;",
  "ARRAY_INDEX: 5;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sNEW_REQ <= 11 when iBUTTONS = 00001000;",
  "OUTCOME:"
};

string str_ASSERT_sNEW_REQ_6 = {
  "ARRAY_NAME: ASSERT_sNEW_REQ;",
  "ARRAY_INDEX: 6;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sNEW_REQ <= 10 when iBUTTONS = 00000100;",
  "OUTCOME:"
};

string str_ASSERT_sNEW_REQ_7 = {
  "ARRAY_NAME: ASSERT_sNEW_REQ;",
  "ARRAY_INDEX: 7;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sNEW_REQ <= 01 when iBUTTONS = 00000010;",
  "OUTCOME:"
};

string str_ASSERT_sNEW_REQ_8 = {
  "ARRAY_NAME: ASSERT_sNEW_REQ;",
  "ARRAY_INDEX: 8;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sNEW_REQ <= 00 when iBUTTONS = 00000001;",
  "OUTCOME:"
};


///////////////// sCNT_OPEN  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
string str_ASSERT_sCNT_OPEN_1 = {
  "ARRAY_NAME: ASSERT_sCNT_OPEN;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 2.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: sCNT_OPEN increments at least once;",
  "OUTCOME:"
};

string str_ASSERT_sCNT_OPEN_2 = {
  "ARRAY_NAME: ASSERT_sCNT_OPEN;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 2.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sCNT_OPEN increments by +1 when in state DOOR_OPEN and <4;",
  "OUTCOME:"
};

string str_ASSERT_sCNT_OPEN_3 = {
  "ARRAY_NAME: ASSERT_sCNT_OPEN;",
  "ARRAY_INDEX: 3;",
  "ARRAY_POINTS: 2.0;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sCNT_OPEN  wraps to 0 after reaching 4 in DOOR_OPEN;",
  "OUTCOME:"
};



///////////////////// sCNT_CLOSE ///////////////////////////////////////////////////////////////////////////////////////////////

string str_ASSERT_sCNT_CLOSE_1 = {
  "ARRAY_NAME: ASSERT_sCNT_CLOSE;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 2.5;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: sCNT_CLOSING increments at least once;",
  "OUTCOME:"
};

string str_ASSERT_sCNT_CLOSE_2 = {
  "ARRAY_NAME: ASSERT_sCNT_CLOSE;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 2.5;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: sCNT_CLOSING increments by +1 when < 2 and in state CLOSING and iOPEN = 0;",
  "OUTCOME:"
};

string str_ASSERT_sCNT_CLOSE_3 = {
  "ARRAY_NAME: ASSERT_sCNT_CLOSE;",
  "ARRAY_INDEX: 3;",
  "ARRAY_POINTS: 2.5;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sCNT_CLOSING  wraps to 0 after reaching 2 in DOOR_CLOSING;",
  "OUTCOME:"
};

string str_ASSERT_sCNT_CLOSE_4 = {
  "ARRAY_NAME: ASSERT_sCNT_CLOSE;",
  "ARRAY_INDEX: 4;",
  "ARRAY_POINTS: 2.5;",
  "STRENGTH: ADVANCED;",
  "CRITERION: TRUE>0 FALSE=0;",
  "DISPLAY: sCNT_CLOSING  resets to 0 after if iOPEN = 1 in DOOR_CLOSING;",
  "OUTCOME:"
};

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

string str_ASSERT_sTC_CLOSE = {
  "ARRAY_NAME: ASSERT_sTC_OPEN_CLOSE;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 0.5;",
  "STRENGTH: UNIQUE;",
  "CRITERION: TRUE>0;",
  "DISPLAY: sTC_CLOSE becomes 1 after sCNT_CLOSING reaches 2;",
  "OUTCOME:"
};

string str_ASSERT_sTC_OPEN = {
  "ARRAY_NAME: ASSERT_sTC_OPEN_CLOSE;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 0.5;",
  "STRENGTH: UNIQUE;",
  "CRITERION: TRUE>0;",
  "DISPLAY: sTC_OPEN becomes 1 after sCNT_OPEN reaches 4;",
  "OUTCOME:"
};



`define ASSERT_GUARD_ID(TESTID)  disable iff (iRST || !assertions_en || (active_test != (TESTID)))
`define ASSERT_GUARD_ANY         disable iff (iRST || !assertions_en)



//////////////////// NEXT STATE  //////////////////////////////////////////////////

ASSERT_sNEXT_STATE: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_NEXT_STATE) ( !$stable(sNEXT_STATE) |=> sSTATE === $past(sNEXT_STATE) ))  $display("%s TRUE", str_ASSERT_sNEXT_STATE);
else $error("%s FALSE", str_ASSERT_sNEXT_STATE);

ASSERT_oFLOOR : assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_OUT) (oFLOOR == sCUR) ) $display("%s TRUE", str_ASSERT_oFLOOR);
else $error("%s FALSE", str_ASSERT_oFLOOR);

ASSERT_oDOOR_OPEN1 : assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_OUT) ((sSTATE == door_open)|-> (oDOOR_OPEN == 1'b1)) ) $display("%s TRUE", str_ASSERT_oDOOR_OPEN_1);
else $error("%s FALSE", str_ASSERT_oDOOR_OPEN_1);

ASSERT_oDOOR_OPEN2 : assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_OUT) ((sSTATE != door_open)|-> (oDOOR_OPEN == 1'b0)) ) $display("%s TRUE", str_ASSERT_oDOOR_OPEN_2);
else $error("%s FALSE", str_ASSERT_oDOOR_OPEN_2);

////////////    sCNT_OPEN    //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

ASSERT_sCNT_OPEN_1 : assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SCNT_OPEN) (sCNT_OPEN > $past(sCNT_OPEN)) ) $display("%s TRUE", str_ASSERT_sCNT_OPEN_1);
else $error("%s FALSE", str_ASSERT_sCNT_OPEN_1);

ASSERT_sCNT_OPEN_2 : assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SCNT_OPEN) (((sSTATE == door_open) && ( sCNT_OPEN < 3'd4) )|=> (sCNT_OPEN == $past(sCNT_OPEN) + 1)) ) $display("%s TRUE", str_ASSERT_sCNT_OPEN_2);
else $error("%s FALSE", str_ASSERT_sCNT_OPEN_2);

ASSERT_sCNT_OPEN_3 : assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SCNT_OPEN) ((sCNT_OPEN == 3'd4) && (sSTATE == door_open) |=> sCNT_OPEN == 3'd0) ) $display("%s TRUE", str_ASSERT_sCNT_OPEN_3);
else $error("%s FALSE", str_ASSERT_sCNT_OPEN_3);



////////////    sCNT_CLOSE    //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

ASSERT_sCNT_CLOSE_1 : assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SCNT_CLOSE) (sCNT_CLOSING > $past(sCNT_CLOSING)) ) $display("%s TRUE", str_ASSERT_sCNT_CLOSE_1);
else $error("%s FALSE", str_ASSERT_sCNT_CLOSE_1);

ASSERT_sCNT_CLOSE_2 : assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SCNT_CLOSE) ( (sSTATE == closing && iOPEN == 1'b0 && sCNT_CLOSING < 2'd2) |=> (sCNT_CLOSING == $past(sCNT_CLOSING) + 1)))  $display("%s TRUE", str_ASSERT_sCNT_CLOSE_2);
else $error("%s FALSE", str_ASSERT_sCNT_CLOSE_2);

ASSERT_sCNT_CLOSE_3: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SCNT_CLOSE) ((sCNT_CLOSING == 2'd2) && (sSTATE == closing) |=> sCNT_CLOSING == 2'd0))  $display("%s TRUE", str_ASSERT_sCNT_CLOSE_3);
else $error("%s FALSE", str_ASSERT_sCNT_CLOSE_3);

ASSERT_sCNT_CLOSE_4: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SCNT_CLOSE) ((iOPEN == 1'd1) |=> sCNT_CLOSING == 2'd0))  $display("%s TRUE", str_ASSERT_sCNT_CLOSE_4);
else $error("%s FALSE", str_ASSERT_sCNT_CLOSE_4);


ASSERT_sTC_OPEN : assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_STC_OPEN) ((sCNT_OPEN == 3'd4) |-> (sTC_OPEN == 1'b1) )) $display("%s TRUE", str_ASSERT_sTC_OPEN);
else $error("%s FALSE", str_ASSERT_sTC_OPEN);

ASSERT_sTC_CLOSE: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_STC_CLOSE) ((sCNT_CLOSING == 2'd2) |-> (sTC_CLOSE == 1'b1) ))  $display("%s TRUE", str_ASSERT_sTC_CLOSE);
else $error("%s FALSE", str_ASSERT_sTC_CLOSE);




/////////////////// kombinacione ///////////////////////////////////////////////////

ASSERT_SDIR_1: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SDIR) ( (sNEW_REQ < sCUR) |-> sDIR === 2'b00 ))  $display("%s TRUE", str_ASSERT_sDIR_1);
else $error("%s FALSE", str_ASSERT_sDIR_1);

ASSERT_SDIR_2: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SDIR) ( (sNEW_REQ == sCUR) |-> sDIR === 2'b01 ))  $display("%s TRUE", str_ASSERT_sDIR_2);
else $error("%s FALSE", str_ASSERT_sDIR_2);

ASSERT_SDIR_3: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SDIR) ( (sNEW_REQ > sCUR) |-> sDIR === 2'b10 ))  $display("%s TRUE", str_ASSERT_sDIR_3);
else $error("%s FALSE", str_ASSERT_sDIR_3);

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

ASSERT_sNEW_REQ_1: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SNEW_REQ) ( (iBUTTONS === 8'b10000000) |-> sNEW_REQ === 2'b11 ))  $display("%s TRUE", str_ASSERT_sNEW_REQ_1);
else $error("%s FALSE", str_ASSERT_sNEW_REQ_1);

ASSERT_sNEW_REQ_2: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SNEW_REQ) ( (iBUTTONS === 8'b01000000) |-> sNEW_REQ === 2'b10 ))  $display("%s TRUE", str_ASSERT_sNEW_REQ_2);
else $error("%s FALSE", str_ASSERT_sNEW_REQ_2);

ASSERT_sNEW_REQ_3: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SNEW_REQ) ( (iBUTTONS === 8'b00100000) |-> sNEW_REQ === 2'b01 ))  $display("%s TRUE", str_ASSERT_sNEW_REQ_3);
else $error("%s FALSE", str_ASSERT_sNEW_REQ_3);

ASSERT_sNEW_REQ_4: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SNEW_REQ) ( (iBUTTONS === 8'b00010000) |-> sNEW_REQ === 2'b00 ))  $display("%s TRUE", str_ASSERT_sNEW_REQ_4);
else $error("%s FALSE", str_ASSERT_sNEW_REQ_4);

ASSERT_sNEW_REQ_5: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SNEW_REQ) ( (iBUTTONS === 8'b00001000) |-> sNEW_REQ === 2'b11 ))  $display("%s TRUE", str_ASSERT_sNEW_REQ_5);
else $error("%s FALSE", str_ASSERT_sNEW_REQ_5);

ASSERT_sNEW_REQ_6: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SNEW_REQ) ( (iBUTTONS === 8'b00000100) |-> sNEW_REQ === 2'b10 ))  $display("%s TRUE", str_ASSERT_sNEW_REQ_6);
else $error("%s FALSE", str_ASSERT_sNEW_REQ_6);

ASSERT_sNEW_REQ_7: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SNEW_REQ) ( (iBUTTONS === 8'b00000010) |-> sNEW_REQ === 2'b01 ))  $display("%s TRUE", str_ASSERT_sNEW_REQ_7);
else $error("%s FALSE", str_ASSERT_sNEW_REQ_7);

ASSERT_sNEW_REQ_8: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SNEW_REQ) ( (iBUTTONS === 8'b00000001) |-> sNEW_REQ === 2'b00 ))  $display("%s TRUE", str_ASSERT_sNEW_REQ_8);
else $error("%s FALSE", str_ASSERT_sNEW_REQ_8);

////////////////////////////  sCUR  ///////////////////////////////////////////////////////////////////////////////////////

ASSERT_sCUR_1: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SCUR) ( ((sSTATE == move_up)) |=> sCUR == $past(sCUR)+1   ))  $display("%s TRUE", str_ASSERT_sCUR_1);
else $error("%s FALSE", str_ASSERT_sCUR_1);

ASSERT_sCUR_2: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SCUR) ( ((sSTATE == move_down)) |=> sCUR == $past(sCUR)-1   ))  $display("%s TRUE", str_ASSERT_sCUR_2);
else $error("%s FALSE", str_ASSERT_sCUR_2);

ASSERT_sCUR_sREQ_1: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SCUR) ( ((sCUR != sREQ) && (sSTATE == move_up)) |=> sCUR == $past(sCUR)+1 ))  $display("%s TRUE", str_ASSERT_sCUR_sREQ_1);
else $error("%s FALSE", str_ASSERT_sCUR_sREQ_1);

ASSERT_sCUR_sREQ_2: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SCUR) ( ((sCUR != sREQ) && (sSTATE == move_down)) |=> sCUR == $past(sCUR)-1 ))  $display("%s TRUE", str_ASSERT_sCUR_sREQ_2);
else $error("%s FALSE", str_ASSERT_sCUR_sREQ_2);

////////////////// FSM //////////////////////////////////////////////////////////////////////////////////////////////////////


ASSERT_sSTATE_IDLE_TO_MOVE_DOWN: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_FSM) (((sSTATE == idle) && (iBUTTONS != 0) && (sDIR == 2'b00))|-> sNEXT_STATE == move_down))  $display("%s TRUE", str_ASSERT_sSTATE_IDLE_TO_MOVE_DOWN);
else $error("%s FALSE", str_ASSERT_sSTATE_IDLE_TO_MOVE_DOWN);

ASSERT_sSTATE_IDLE_TO_MOVE_UP: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_FSM) (((sSTATE == idle) && (iBUTTONS != 0) && (sDIR == 2'b10))|-> sNEXT_STATE == move_up))  $display("%s TRUE", str_ASSERT_sSTATE_IDLE_TO_MOVE_UP);
else $error("%s FALSE", str_ASSERT_sSTATE_IDLE_TO_MOVE_UP);

ASSERT_sSTATE_IDLE_TO_DOOR_OPEN: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_FSM) (((sSTATE == idle) && (iBUTTONS != 0) && (sDIR == 2'b01))|-> sNEXT_STATE == door_open))  $display("%s TRUE", str_ASSERT_sSTATE_IDLE_TO_DOOR_OPEN);
else $error("%s FALSE", str_ASSERT_sSTATE_IDLE_TO_DOOR_OPEN);

ASSERT_sSTATE_MOVE_DOWN_TO_DOOR_OPEN: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_FSM) (((sSTATE == move_down) && (sCUR == sREQ))|-> sNEXT_STATE == door_open))  $display("%s TRUE", str_ASSERT_sSTATE_MOVE_DOWN_TO_DOOR_OPEN);
else $error("%s FALSE", str_ASSERT_sSTATE_MOVE_DOWN_TO_DOOR_OPEN);

ASSERT_sSTATE_MOVE_UP_TO_DOOR_OPEN: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_FSM) (((sSTATE == move_up) && (sCUR == sREQ))|-> sNEXT_STATE == door_open))  $display("%s TRUE", str_ASSERT_sSTATE_MOVE_UP_TO_DOOR_OPEN);
else $error("%s FALSE", str_ASSERT_sSTATE_MOVE_UP_TO_DOOR_OPEN);

ASSERT_sSTATE_DOOR_OPEN_TO_CLOSING: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_FSM) (((sSTATE == door_open) && (sTC_OPEN == 1'b1))|-> sNEXT_STATE == closing))  $display("%s TRUE", str_ASSERT_sSTATE_DOOR_OPEN_TO_CLOSING);
else $error("%s FALSE", str_ASSERT_sSTATE_DOOR_OPEN_TO_CLOSING);

ASSERT_sSTATE_CLOSING_TO_DOOR_OPEN: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_FSM) (((sSTATE == closing) && (iOPEN == 1'b1))|-> sNEXT_STATE == door_open))  $display("%s TRUE", str_ASSERT_sSTATE_CLOSING_TO_DOOR_OPEN);
else $error("%s FALSE", str_ASSERT_sSTATE_CLOSING_TO_DOOR_OPEN);

ASSERT_sSTATE_CLOSING_TO_IDLE: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_FSM) (((sSTATE == closing) && (sTC_CLOSE == 1'b1))|-> sNEXT_STATE == idle))  $display("%s TRUE", str_ASSERT_sSTATE_CLOSING_TO_IDLE);
else $error("%s FALSE", str_ASSERT_sSTATE_CLOSING_TO_IDLE);

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

ASSERT_sREQ: assert property (@(posedge iCLK) `ASSERT_GUARD_ID(T_SREQ) ((iBUTTONS != 8'b0)|=> sREQ == $past(sNEW_REQ)))  $display("%s TRUE", str_ASSERT_sREQ);
else $error("%s FALSE", str_ASSERT_sREQ);

