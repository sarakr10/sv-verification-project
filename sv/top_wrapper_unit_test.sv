import pack::*;

`include "svunit_defines.svh"
`include "top_wrapper.sv"

module top_wrapper_unit_test;
  	import svunit_pkg::svunit_testcase;

  	string name = "top_wrapper_ut";
  	svunit_testcase svunit_ut;

	//tstate sNEXT_STATE, sSTATE;
	logic [2:0] sSTATE;
	logic [2:0] sNEXT_STATE;

	localparam iCLK_period = 10;
	reg iRST;
	reg iCLK;
	reg iOPEN;
	reg [7:0] iBUTTONS;

	wire [1:0] oFLOOR;
	wire oDOOR_OPEN;

	reg [1:0] sNEW_REQ;
	reg [1:0] sREQ;
	reg [1:0] sCUR;
	reg [1:0] sDIR;
	reg [2:0] sCNT_OPEN;
	reg [1:0] sCNT_CLOSING;
	reg sTC_OPEN;
	reg sTC_CLOSE;


	top_wrapper my_top_wrapper(.*);
	assign sSTATE      = 3'(my_top_wrapper.top_inst.sstate);
	assign sNEXT_STATE = 3'(my_top_wrapper.top_inst.snext_state);
	//assign sSTATE      = my_top_wrapper.top_inst.sstate;
   //assign sNEXT_STATE = my_top_wrapper.top_inst.snext_state;
	assign sNEW_REQ = my_top_wrapper.top_inst.sNEW_REQ;
	assign sREQ = my_top_wrapper.top_inst.sREQ;
	assign sCUR = my_top_wrapper.top_inst.sCUR;
	assign sDIR = my_top_wrapper.top_inst.sDIR;
	assign sCNT_OPEN = my_top_wrapper.top_inst.sCNT_OPEN;
	assign sCNT_CLOSING = my_top_wrapper.top_inst.sCNT_CLOSING;
	assign sTC_OPEN = my_top_wrapper.top_inst.sTC_OPEN;
	assign sTC_CLOSE = my_top_wrapper.top_inst.sTC_CLOSE;

	
typedef enum int {
  T_NONE      = 0,
  T_SCNT_OPEN = 1,
  T_SCNT_CLOSE = 2,
  T_NEXT_STATE = 3,
  T_SDIR = 4,
  T_SNEW_REQ = 5,
  T_SCUR = 6,
  T_FSM = 7,
  T_SREQ = 8,
  T_OUT = 9,
  T_STC_OPEN = 10,
  T_STC_CLOSE = 11,
  T_FUNCTIONAL_1 = 12,
  T_FUNCTIONAL_2 = 13,
  T_FUNCTIONAL_3 = 14
} test_id_t;

bit       assertions_en;
test_id_t active_test;

    `include "top_assertions_incl.sv"

	function void build();
		svunit_ut = new(name);
	endfunction

	task setup();
		svunit_ut.setup();
		assertions_en = 1'b1;
    		active_test   = T_NONE;

    		// baseline known state
    		apply_reset(2);
	endtask

	task teardown();
		assertions_en = 1'b0;
  		active_test   = T_NONE;
  	
 		svunit_ut.teardown();
  	endtask
// Small helpers (more robust than #(N*iCLK_period))
  task automatic wait_cycles(int unsigned n);
    repeat (n) @(posedge iCLK);
  endtask

  task automatic apply_reset(int unsigned n_cycles_asserted = 2);
    iRST = 1'b1;
    wait_cycles(n_cycles_asserted);
    iRST = 1'b0;
    wait_cycles(1);
  endtask
      
    initial begin
		$assertvacuousoff(0);
		iCLK = 0;

		forever begin
			#5 iCLK = ~iCLK;
		end
	end

`SVUNIT_TESTS_BEGIN
	`SVTEST(TESTIRANJE_SCNT_OPEN)
		
		active_test = T_SCNT_OPEN;
		iBUTTONS = 8'b0;
		iOPEN = 1'b0;
		
		apply_reset(2);
		
		force my_top_wrapper.top_inst.sstate = 3'(\door_open ); 
		wait_cycles(12);
	
		force my_top_wrapper.top_inst.sstate = 3'(\idle );
        wait_cycles(5);

		release my_top_wrapper.top_inst.sstate;
		

		active_test = T_NONE;

	`SVTEST_END

	`SVTEST(TESTIRANJE_SCNT_CLOSE)
		
		active_test = T_SCNT_CLOSE;
		iOPEN = 1'b0;
		iBUTTONS = 8'b0;
		
		apply_reset(2);
		
		force my_top_wrapper.top_inst.sstate = 3'(\closing ); 
		wait_cycles(8);

		force my_top_wrapper.top_inst.sCNT_CLOSING = 2'd1; 
		wait_cycles(1);
		release my_top_wrapper.top_inst.sCNT_CLOSING;

		iOPEN = 1'b1;

		wait_cycles(1);

		iOPEN = 1'b0;
		
		wait_cycles(5);

		release my_top_wrapper.top_inst.sstate;
		

		active_test = T_NONE;

	`SVTEST_END

	`SVTEST(TESTIRANJE_SNEW_REQ)
		
		active_test = T_SNEW_REQ;
		iBUTTONS = 8'b0;
		iOPEN = 1'b0;
		
		apply_reset(2);
		
		iBUTTONS = 8'b10000000;
		wait_cycles(2);
		apply_reset(2);

		iBUTTONS = 8'b01000000;
        wait_cycles(2);
		apply_reset(2);

		iBUTTONS = 8'b00100000;
        wait_cycles(2);
		apply_reset(2);

		iBUTTONS = 8'b00010000;
        wait_cycles(2);
		apply_reset(2);

		iBUTTONS = 8'b00001000;
        wait_cycles(2);
		apply_reset(2);

		iBUTTONS = 8'b00000100;
        wait_cycles(2);
		apply_reset(2);

		iBUTTONS = 8'b00000010;
        wait_cycles(2);
		apply_reset(2);

		iBUTTONS = 8'b00000001;
        wait_cycles(2);
		apply_reset(2);
		active_test = T_NONE;

	`SVTEST_END

	
	`SVTEST(TESTIRANJE_SNEXT_STATE)
		
		active_test = T_NEXT_STATE;
		iBUTTONS = 8'b0;
		iOPEN = 1'b0;
		
		apply_reset(2);
 
    	//ide se na treci sprat
   	 	iBUTTONS = 8'b00001000;
    	wait_cycles(2);
    	iBUTTONS = 8'b00000000;
    
    	// move_up za jedan sprat, door_open, closing, idle
    	wait_cycles(25);
 
    	//bira se prvi sprat
    	iBUTTONS = 8'b00100000;
    	wait_cycles(2);
    	iBUTTONS = 8'b00000000;
    
    	// move_down dva sprata, door_open, closing, idle
    	wait_cycles(30);
		

		active_test = T_NONE;

	`SVTEST_END

	`SVTEST(TESTIRANJE_SDIR)
		
		active_test = T_SDIR;
		iBUTTONS = 8'b0;
		iOPEN = 1'b0;
		
		apply_reset(2);
		
		force my_top_wrapper.top_inst.sNEW_REQ = 2'b00;
		force my_top_wrapper.top_inst.sCUR = 2'b00;
		wait_cycles(5);

		force my_top_wrapper.top_inst.sNEW_REQ = 2'b11;
		force my_top_wrapper.top_inst.sCUR = 2'b00;
        wait_cycles(5);

		force my_top_wrapper.top_inst.sNEW_REQ = 2'b01;
		force my_top_wrapper.top_inst.sCUR = 2'b11;
        wait_cycles(5);

		release my_top_wrapper.top_inst.sNEW_REQ;
		release my_top_wrapper.top_inst.sCUR;
		

		active_test = T_NONE;

	`SVTEST_END
		
		

	`SVTEST(TESTIRANJE_SCUR)
		
		active_test = T_SCUR;
		iBUTTONS = 8'b0;
		iOPEN = 1'b0;
		
		apply_reset(2);
		
		force my_top_wrapper.top_inst.sCUR = 2'b00;
		force my_top_wrapper.top_inst.sREQ = 2'b11;
		force my_top_wrapper.top_inst.sstate = 3'(\move_up );
        wait_cycles(1);
		release my_top_wrapper.top_inst.sCUR;
		release my_top_wrapper.top_inst.sstate;
		release my_top_wrapper.top_inst.sREQ;
		wait_cycles(2);

		force my_top_wrapper.top_inst.sCUR = 2'b11;
		force my_top_wrapper.top_inst.sREQ = 2'b00;
		force my_top_wrapper.top_inst.sstate = 3'(\move_down ); 
		wait_cycles(1);
		release my_top_wrapper.top_inst.sCUR;
		release my_top_wrapper.top_inst.sstate;
		release my_top_wrapper.top_inst.sREQ;
		wait_cycles(2);


		active_test = T_NONE;

	`SVTEST_END

	`SVTEST(TESTIRANJE_FSM)
	
	    active_test = T_FSM;
	    iBUTTONS = 8'b0;
	    iOPEN = 1'b0;
	
	    apply_reset(2);

	
	    // --- IDLE -> MOVE_DOWN ---
	    force my_top_wrapper.top_inst.sstate = 3'(\idle );
	    force my_top_wrapper.top_inst.sDIR = 2'b00;
	    iBUTTONS = 8'b00100000;
	    wait_cycles(1);  // uslovi stabilni, sad se proverava
		release my_top_wrapper.top_inst.sstate;
	    wait_cycles(2);
	    release my_top_wrapper.top_inst.sDIR;
	    iBUTTONS = 8'b0;

		apply_reset(2);
	    // --- IDLE -> MOVE_UP ---
	    force my_top_wrapper.top_inst.sstate = 3'(\idle );
	    force my_top_wrapper.top_inst.sDIR = 2'b10;
	    iBUTTONS = 8'b00001000;
	    wait_cycles(1);
		release my_top_wrapper.top_inst.sstate;
	    wait_cycles(2);
	    release my_top_wrapper.top_inst.sDIR;
	    iBUTTONS = 8'b0;

		apply_reset(2);


    	// --- IDLE -> DOOR_OPEN ---
    	force my_top_wrapper.top_inst.sstate = 3'(\idle );
    	force my_top_wrapper.top_inst.sDIR = 2'b01;
    	iBUTTONS = 8'b00000010;
    	wait_cycles(1);
		release my_top_wrapper.top_inst.sstate;
    	wait_cycles(2);
    	release my_top_wrapper.top_inst.sDIR;
    	iBUTTONS = 8'b0;
		apply_reset(2);

		apply_reset(2);

    	// --- MOVE_DOWN -> DOOR_OPEN ---
    	force my_top_wrapper.top_inst.sstate = 3'(\move_down );
    	force my_top_wrapper.top_inst.sCUR = 2'b10;
    	force my_top_wrapper.top_inst.sREQ = 2'b10;
    	wait_cycles(1);
		release my_top_wrapper.top_inst.sstate;
    	wait_cycles(1);
    	release my_top_wrapper.top_inst.sCUR;
    	release my_top_wrapper.top_inst.sREQ;
		wait_cycles(1);

		apply_reset(2);


  	// --- MOVE_UP -> DOOR_OPEN ---
    	force my_top_wrapper.top_inst.sstate = 3'(\move_up );
    	force my_top_wrapper.top_inst.sCUR = 2'b10;
    	force my_top_wrapper.top_inst.sREQ = 2'b10;
		wait_cycles(1);
		release my_top_wrapper.top_inst.sstate;
    	wait_cycles(1);
    	release my_top_wrapper.top_inst.sCUR;
    	release my_top_wrapper.top_inst.sREQ;
		wait_cycles(1);

		apply_reset(2);
  
    	// --- DOOR_OPEN -> CLOSING ---
    	force my_top_wrapper.top_inst.sstate = 3'(\door_open );
    	force my_top_wrapper.top_inst.sTC_OPEN = 1'b1;
    	wait_cycles(1);
		release my_top_wrapper.top_inst.sstate;
    	wait_cycles(2);
    	release my_top_wrapper.top_inst.sTC_OPEN;

		apply_reset(2);

    	// --- CLOSING -> DOOR_OPEN (iOPEN=1) ---
    	force my_top_wrapper.top_inst.sstate = 3'(\closing );
    	iOPEN = 1'b1;
   		wait_cycles(1);
		release my_top_wrapper.top_inst.sstate;
    	wait_cycles(2);
    	iOPEN = 1'b0;

		apply_reset(2);

    	// --- CLOSING -> IDLE (sTC_CLOSE=1) ---
   		force my_top_wrapper.top_inst.sstate = 3'(\closing );
    	force my_top_wrapper.top_inst.sCNT_CLOSING = 2'd2;
    	wait_cycles(1);
		#1;
		release my_top_wrapper.top_inst.sstate;
		release my_top_wrapper.top_inst.sCNT_CLOSING;
    	wait_cycles(1);
    
		wait_cycles(1);
    

    	active_test = T_NONE;

	`SVTEST_END

	`SVTEST(TESTIRANJE_SREQ)
		
		active_test = T_SREQ;
		iBUTTONS = 8'b0;
		iOPEN = 1'b0;
		
		apply_reset(2);
		
		iBUTTONS = 8'b00100000;
		wait_cycles(2);
	
		iBUTTONS = 8'b10000000;
		force my_top_wrapper.top_inst.sNEW_REQ = 2'b11;
        wait_cycles(2);

		release my_top_wrapper.top_inst.sNEW_REQ;
		

		active_test = T_NONE;

	`SVTEST_END

	`SVTEST(TESTIRANJE_STC_CLOSE)
		
		active_test = T_STC_CLOSE;
		iBUTTONS = 8'b0;
		iOPEN = 1'b0;
		
		apply_reset(2);
		force my_top_wrapper.top_inst.sTC_CLOSE = 1'b0;
		wait_cycles(2);
		release my_top_wrapper.top_inst.sTC_CLOSE;
		force my_top_wrapper.top_inst.sCNT_CLOSING = 2'b10;
		wait_cycles(2);

		release my_top_wrapper.top_inst.sCNT_CLOSING;
		
		

		active_test = T_NONE;

	`SVTEST_END

	`SVTEST(TESTIRANJE_STC_OPEN)
		
		active_test = T_STC_OPEN;
		iBUTTONS = 8'b0;
		iOPEN = 1'b0;
		
		apply_reset(2);
		force my_top_wrapper.top_inst.sTC_OPEN = 1'b0;
		wait_cycles(2);
		release my_top_wrapper.top_inst.sTC_OPEN;
		force my_top_wrapper.top_inst.sCNT_OPEN = 3'b100;
		wait_cycles(2);

		release my_top_wrapper.top_inst.sCNT_OPEN;
		

		active_test = T_NONE;

	`SVTEST_END

	`SVTEST(TESTIRANJE_IZLAZA)
		
		active_test = T_OUT;
		iBUTTONS = 8'b0;
		iOPEN = 1'b0;
		
		apply_reset(2);
	
		force my_top_wrapper.top_inst.sCUR = 2'b01;
		force my_top_wrapper.top_inst.sstate = 3'(\door_open );
		wait_cycles(2);

		force my_top_wrapper.top_inst.sCUR = 2'b11;
		force my_top_wrapper.top_inst.sstate = 3'(\closing );
		wait_cycles(2);

		force my_top_wrapper.top_inst.sCUR = 2'b10;
		force my_top_wrapper.top_inst.sstate = 3'(\move_up );
		wait_cycles(2);

		release my_top_wrapper.top_inst.sCUR;
		release my_top_wrapper.top_inst.sstate;

		active_test = T_NONE;

	`SVTEST_END

	`SVTEST(TESTIRANJE_FUNKCIONALNOSTI_1)
 
    	active_test = T_FUNCTIONAL_1;
    	iBUTTONS = 8'b0;
   	 	iOPEN = 1'b0;
 
    	apply_reset(2);

 
   		//poziva se na prizemlju
    	iBUTTONS = 8'b00000001;
    	wait_cycles(2);
    	iBUTTONS = 8'b00000000;

    	// door_open + closing + idle
    	wait_cycles(20);
 
    	//trazi se 2. sprat
    	iBUTTONS = 8'b01000000;
    	wait_cycles(2);
    	iBUTTONS = 8'b00000000;
    
    	// move_up + door_open + closing + idle
    	wait_cycles(30);
 
    	active_test = T_NONE;
 
	`SVTEST_END
 
 
	`SVTEST(TESTIRANJE_FUNKCIONALNOSTI_2)
 
    	active_test = T_FUNCTIONAL_2;
    	iBUTTONS = 8'b0;
    	iOPEN = 1'b0;

   	 	apply_reset(2);

		//lift mora biti na drugom spratu
    	force my_top_wrapper.top_inst.sCUR = 2'b10;
    	wait_cycles(1);
    	release my_top_wrapper.top_inst.sCUR;
 
    	//ide se na treci sprat
    	iBUTTONS = 8'b00001000;
   		wait_cycles(2);
    	iBUTTONS = 8'b00000000;
    
    	// move_up za jedan sprat, door_open, closing, idle
    	wait_cycles(25);
 
   		 //bira se prvi sprat
    	iBUTTONS = 8'b00100000;
    	wait_cycles(2);
    	iBUTTONS = 8'b00000000;
    
    	// move_down dva sprata, door_open, closing, idle
    	wait_cycles(30);
 
    	active_test = T_NONE;
 
	`SVTEST_END
 
 

	`SVTEST(TESTIRANJE_FUNKCIONALNOSTI_3)

    	active_test = T_FUNCTIONAL_3;
    	iBUTTONS = 8'b0;
    	iOPEN    = 1'b0;

    	apply_reset(2);

    	iBUTTONS = 8'b00000001;
    	wait_cycles(2);
    	iBUTTONS = 8'b00000000;
    
    	wait_cycles(4);

    	iOPEN = 1'b1;
    	wait_cycles(2);
    	iOPEN = 1'b0;
    	wait_cycles(20);

    	active_test = T_NONE;

	`SVTEST_END


`SVUNIT_TESTS_END


		

endmodule
