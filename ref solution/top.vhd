--------------------------------------------------------------
-- OBAVEZNO UPIŠITE PODATKE u DIZAJN I TEST BENCH VHD DATOTEKE
-- ZADACI BEZ UNETIH PODATAKA NEĆE BITI PREGLEDANI !!!
-- Ime i prezime:	
-- Broj indeksa:
-- Datum: 
-- Grupa zadatka:
--------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity top is
	port(
		iRST  					: in  std_logic;
		iCLK  					: in  std_logic;
		iOPEN  					: in std_logic;
		iBUTTONS					: in std_logic_vector(7 downto 0);	
		oFLOOR					: out std_logic_vector(1 downto 0);
		oDOOR_OPEN				: out std_logic
	);
end entity;

architecture Behavioral of top is
		
	type tSTATE is (IDLE, CLOSING, MOVE_UP, MOVE_DOWN, DOOR_OPEN);
	signal sSTATE, sNEXT_STATE : tSTATE;
	
	signal sNEW_REQ : std_logic_vector(1 downto 0);
	signal sREQ : std_logic_vector(1 downto 0);
	signal sCUR : std_logic_vector(1 downto 0);
	signal sDIR : std_logic_vector(1 downto 0);
	signal sCNT_OPEN : std_logic_vector(2 downto 0);
	signal sCNT_CLOSING : std_logic_vector(1 downto 0);
	signal sTC_OPEN : std_logic;
	signal sTC_CLOSE : std_logic;
	
-- ##IZNAD OVE LINIJE NE MENJATI KOD, U SUPROTNOM CE ZADATAK BITI OCENJEN SA 0 !!!!!!##

		
begin

	-- registar za pamcenje stanja automata
	process (iCLK, iRST) begin
		if (iRST = '1') then
			sSTATE <= IDLE;
		elsif (rising_edge(iCLK)) then
			sSTATE <= sNEXT_STATE;
		end if;
	end process;
	
	-- funkcija prelaza
	process (sSTATE, iBUTTONS, sDIR, sCUR, sREQ, sTC_OPEN, sTC_CLOSE, iOPEN) begin
		case sSTATE is
			when IDLE =>
				if iBUTTONS /= 0 and sDIR = 0 then
					sNEXT_STATE <= MOVE_DOWN;
				elsif iBUTTONS /= 0 and sDIR = 1 then
					sNEXT_STATE <= DOOR_OPEN;
				elsif iBUTTONS /= 0 and sDIR = 2 then
					sNEXT_STATE <= MOVE_UP;
				else
					sNEXT_STATE <= sSTATE;
				end if;
			when MOVE_UP =>
				if sCUR = sREQ then
					sNEXT_STATE <= DOOR_OPEN;
				else
					sNEXT_STATE <= sSTATE;
				end if;
			when MOVE_DOWN =>
				if sCUR = sREQ then
					sNEXT_STATE <= DOOR_OPEN;
				else
					sNEXT_STATE <= sSTATE;
				end if;
			when DOOR_OPEN =>
				if sTC_OPEN = '1' then
					sNEXT_STATE <= CLOSING;
				else
					sNEXT_STATE <= sSTATE;
				end if;
			when others => -- CLOSING
				if iOPEN = '1' then
					sNEXT_STATE <= DOOR_OPEN;
				elsif sTC_CLOSE = '1' then
					sNEXT_STATE <= IDLE;
				else
					sNEXT_STATE <= sSTATE;
				end if;
		end case;
	end process;
	
	-- funkcija izlaza - brojac za racunanje trenutnog sprata
	process (iCLK, iRST) begin
		if (iRST = '1') then
			sCUR <= "00";
		elsif (rising_edge(iCLK)) then
			if sCUR /= sREQ then
				if sSTATE = MOVE_UP then
					sCUR <= sCUR + 1;
				elsif sSTATE = MOVE_DOWN then
					sCUR <= sCUR - 1;
				end if;
			end if;
		end if;
	end process;
	
	oFLOOR <= sCUR;
	oDOOR_OPEN <= '1' when sSTATE = DOOR_OPEN else '0';
	
	-- brojac za otvorena vrata
	process (iCLK, iRST) begin
		if (iRST = '1') then
			sCNT_OPEN <= "000";
		elsif (rising_edge(iCLK)) then
			if (sSTATE = DOOR_OPEN) then	-- brojac po modulu 5 sek
				if (sCNT_OPEN = 4) then
					sCNT_OPEN <= "000";
				else
					sCNT_OPEN <= sCNT_OPEN + 1;
				end if;
			end if;
		end if;
	end process;
	
	sTC_OPEN <= '1' when sCNT_OPEN = 4 else '0';
	
	-- brojac za zatvaranje
	process (iCLK, iRST) begin
		if (iRST = '1') then
			sCNT_CLOSING <= "00";
		elsif (rising_edge(iCLK)) then
			if (iOPEN = '1') then	-- ako je pritisnuto iOPEN
				sCNT_CLOSING <= "00";
			elsif (sSTATE = CLOSING) then	-- brojac po modulu 3 sek (0, 1, 2)
				if (sCNT_CLOSING = 2) then
					sCNT_CLOSING <= "00";
				else
					sCNT_CLOSING <= sCNT_CLOSING + 1;
				end if;
			end if;
		end if;
	end process;
	
	sTC_CLOSE <= '1' when sCNT_CLOSING = 2 else '0';
	
	-- komparator za odredjivanje sledeceg sprata (stoji, gore, dole)
	sDIR <= 	"00" when sNEW_REQ < sCUR else 	-- dole
				"01" when sNEW_REQ = sCUR else 	-- stoji
				"10";										-- gore
	
	-- lookup tabela
	sNEW_REQ <= "11" when iBUTTONS = "10000000" else
					"10" when iBUTTONS = "01000000" else
					"01" when iBUTTONS = "00100000" else
					"00" when iBUTTONS = "00010000" else
					"11" when iBUTTONS = "00001000" else
					"10" when iBUTTONS = "00000100" else
					"01" when iBUTTONS = "00000010" else
					"00";
				
	-- reg za cuvanje trazenog sprata
	process (iCLK, iRST) begin
		if (iRST = '1') then
			sREQ <= "00";
		elsif (rising_edge(iCLK)) then
			if (iBUTTONS /= 0) then
				sREQ <= sNEW_REQ;
			end if;
		end if;
	end process;
					
end architecture;