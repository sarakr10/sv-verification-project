string str_ASSERT_GROUND_TO_SECOND_1 = {
  "ARRAY_NAME: ASSERT_GROUND_TO_SECOND;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 2.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: TB1 Request sent from ground floor to go to second floor;",
  "OUTCOME:"
};

string str_ASSERT_GROUND_TO_SECOND_2 = {
  "ARRAY_NAME: ASSERT_GROUND_TO_SECOND;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 2.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: TB1 Button pressed on ground floor reset after two periods;",
  "OUTCOME:"
};

string str_ASSERT_GROUND_TO_SECOND_3 = {
  "ARRAY_NAME: ASSERT_GROUND_TO_SECOND;",
  "ARRAY_INDEX: 3;",
  "ARRAY_POINTS: 2.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: TB1 Button pressed on ground floor to go to second floor reset after two periods;",
  "OUTCOME:"
};

string str_ASSERT_THIRD_TO_FIRST_1 = {
  "ARRAY_NAME: ASSERT_THIRD_TO_FIRST;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 1.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: TB2 Request sent from third floor to go to first floor;",
  "OUTCOME:"
};

string str_ASSERT_THIRD_TO_FIRST_2 = {
  "ARRAY_NAME: ASSERT_THIRD_TO_FIRST;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 2.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: TB2 Button pressed on third floor reset after two periods;",
  "OUTCOME:"
};

string str_ASSERT_THIRD_TO_FIRST_3 = {
  "ARRAY_NAME: ASSERT_THIRD_TO_FIRST;",
  "ARRAY_INDEX: 3;",
  "ARRAY_POINTS: 2.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: TB2 Button pressed on third floor to go to first floor reset after two periods;",
  "OUTCOME:"
};

string str_ASSERT_GROUND_1 = {
  "ARRAY_NAME: ASSERT_GROUND;",
  "ARRAY_INDEX: 1;",
  "ARRAY_POINTS: 2.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: TB3 Request sent from ground floor, open button pressed;",
  "OUTCOME:"
};

string str_ASSERT_GROUND_2 = {
  "ARRAY_NAME: ASSERT_GROUND;",
  "ARRAY_INDEX: 2;",
  "ARRAY_POINTS: 2.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: TB3 Button pressed on ground floor released after two periods;",
  "OUTCOME:"
};


string str_ASSERT_GROUND_3 = {
  "ARRAY_NAME: ASSERT_GROUND;",
  "ARRAY_INDEX: 3;",
  "ARRAY_POINTS: 2.0;",
  "STRENGTH: BASIC;",
  "CRITERION: TRUE>0;",
  "DISPLAY: TB3 open button released;",
  "OUTCOME:"
};





ASSERT_GROUND_TO_SECOND_1 : assert property (@(posedge sCLK) disable iff (sRST) (sBUTTONS == 8'b00000001 |-> ##[2:20]first_match(sBUTTONS == 8'b01000000))) $display("%s TRUE", str_ASSERT_GROUND_TO_SECOND_1);
else $error("%s FALSE", str_ASSERT_GROUND_TO_SECOND_1);

ASSERT_GROUND_TO_SECOND_2 : assert property (@(posedge sCLK) disable iff (sRST) ((sBUTTONS == 8'b00000001)|->(##2 sBUTTONS == 8'b00000000))) $display("%s TRUE", str_ASSERT_GROUND_TO_SECOND_2);
else $error("%s FALSE", str_ASSERT_GROUND_TO_SECOND_2);

ASSERT_GROUND_TO_SECOND_3 : assert property (@(posedge sCLK) disable iff (sRST) ((sBUTTONS == 8'b01000000)|->(##2 sBUTTONS == 8'b00000000))) $display("%s TRUE", str_ASSERT_GROUND_TO_SECOND_3);
else $error("%s FALSE", str_ASSERT_GROUND_TO_SECOND_3);


ASSERT_THIRD_TO_FIRST_1 : assert property (@(posedge sCLK) disable iff (sRST) ((sBUTTONS == 8'b00001000) |-> ##[2:20]first_match(sBUTTONS == 8'b00100000))) $display("%s TRUE", str_ASSERT_THIRD_TO_FIRST_1);
else $error("%s FALSE", str_ASSERT_THIRD_TO_FIRST_1);

ASSERT_THIRD_TO_FIRST_2 : assert property (@(posedge sCLK) disable iff (sRST) ((sBUTTONS == 8'b00001000)|->(##2 sBUTTONS == 8'b00000000))) $display("%s TRUE", str_ASSERT_THIRD_TO_FIRST_2);
else $error("%s FALSE", str_ASSERT_THIRD_TO_FIRST_2);

ASSERT_THIRD_TO_FIRST_3 : assert property (@(posedge sCLK) disable iff (sRST) ((sBUTTONS == 8'b00100000)|->(##2 sBUTTONS == 8'b00000000))) $display("%s TRUE", str_ASSERT_THIRD_TO_FIRST_3);
else $error("%s FALSE", str_ASSERT_THIRD_TO_FIRST_3);

ASSERT_GROUND_1 : assert property (@(posedge sCLK) disable iff (sRST) ((sBUTTONS == 8'b00000001) |-> ##[1:20]first_match(sOPEN == 1'b1) )) $display("%s TRUE", str_ASSERT_GROUND_1);
else $error("%s FALSE", str_ASSERT_GROUND_1);

ASSERT_GROUND_2 : assert property (@(posedge sCLK) disable iff (sRST) ((sBUTTONS == 8'b00000001)|->(##2 sBUTTONS == 8'b00000000))) $display("%s TRUE", str_ASSERT_GROUND_2);
else $error("%s FALSE", str_ASSERT_GROUND_2);

ASSERT_GROUND_3 : assert property (@(posedge sCLK) disable iff (sRST) (sOPEN == 1'b1 |-> ##2 sOPEN == 1'b0)) $display("%s TRUE", str_ASSERT_GROUND_3);
else $error("%s FALSE", str_ASSERT_GROUND_3);
