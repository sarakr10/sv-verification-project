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

entity top_tb is
end entity;

architecture Test of top_tb is

		signal sRST  					: std_logic;
		signal sCLK  					: std_logic;
		signal sOPEN  					: std_logic := '0';
		signal sBUTTONS				: std_logic_vector(7 downto 0) := "00000000";	
		signal sFLOOR					: std_logic_vector(1 downto 0);
		signal sDOOR_OPEN				: std_logic;
		
		constant iCLK_period : time := 10 ns; 

		component top is
		port(
			iRST  					: in  std_logic;
			iCLK  					: in  std_logic;
			iOPEN  					: in std_logic;
			iBUTTONS					: in std_logic_vector(7 downto 0);	
			oFLOOR					: out std_logic_vector(1 downto 0);
			oDOOR_OPEN				: out std_logic
		);
		end component;

begin
		uut : top port map
		(
			iRST  					=> sRST,  					
			iCLK  					=> sCLK,  					
			iOPEN  					=> sOPEN,
			iBUTTONS					=> sBUTTONS,
			oFLOOR					=> sFLOOR,
			oDOOR_OPEN				=> sDOOR_OPEN
		 );
		
		CLK_process: process
		begin
			sCLK <= '0';
			wait for iCLK_period / 2; -- iCLK_period je konstanta
			sCLK <= '1';
			wait for iCLK_period / 2;
		end process;
	
		stim_proc : process
		begin
-- ##IZNAD OVE LINIJE NE MENJATI KOD, U SUPROTNOM CE ZADATAK BITI OCENJEN SA 0 !!!!!!##		
			
			-- Resetovati sistem tačno 3.25 perioda takta
			sRST <= '1';
			wait for 3.25 * iCLK_PERIOD;
			sRST <= '0';
			
			-- Prvi slučaj:
			-- Prva osoba pritiska dugmić u prizemlju, a zatim se vozi na drugi sprat gde izlazi.
			sBUTTONS <= "00000001";
			wait for 2 * iCLK_PERIOD;
			sBUTTONS <= "00000000";
			wait for 10 * iCLK_PERIOD; -- otvaranje i zatvaranje lifta
			
			sBUTTONS <= "01000000";
			wait for 2 * iCLK_PERIOD;
			sBUTTONS <= "00000000";
			wait for 15 * iCLK_PERIOD; -- odlazak do drugog, otvaranje i zatvaranje
			
			-- Druga osoba zove lift na trećem spratu i vozi se na prvi.
			sBUTTONS <= "00001000";
			wait for 2 * iCLK_PERIOD;
			sBUTTONS <= "00000000";
			wait for 12 * iCLK_PERIOD; -- odlazak do treceg, otvaranje i zatvaranje
			
			sBUTTONS <= "00100000";
			wait for 2 * iCLK_PERIOD;
			sBUTTONS <= "00000000";
			wait for 15 * iCLK_PERIOD; -- dok ne dodje do treceg
			
			-- Treća osoba zove lift na prvom spratu i vozi se u prizemlje.
			-- Nakon što treća osoba izađe (odnosno kada se lift zatvori ponovo) resetovati sistem na 10 perioda takta.
			sBUTTONS <= "00000010";
			wait for 2 * iCLK_PERIOD;
			sBUTTONS <= "00000000";
			wait for 12 * iCLK_PERIOD; -- odlazak do prvog, otvaranje i zatvaranje
			
			sBUTTONS <= "00010000";
			wait for 2 * iCLK_PERIOD;
			sBUTTONS <= "00000000";
			wait for 10 * iCLK_PERIOD; -- odlazak do prizemlja, otvaranje i zatvaranje
			
			sRST <= '1';
			wait for 10 * iCLK_PERIOD;
			sRST <= '0';
			
			-- Drugi slučaj:
			-- Prva osoba poziva lift na trećem spratu, a zatim silazi na drugi sprat.
			sBUTTONS <= "00001000";
			wait for 2 * iCLK_PERIOD;
			sBUTTONS <= "00000000";
			wait for 15 * iCLK_PERIOD; -- odlazak do treceg, otvaranje i zatvaranje
			
			sBUTTONS <= "01000000";
			wait for 2 * iCLK_PERIOD;
			sBUTTONS <= "00000000";
			wait for 12 * iCLK_PERIOD; -- odlazak do drugog, otvaranje i zatvaranje
			
			-- Druga osoba zove lift u prizemlju i ulazi u njega.
			-- Dok se vrata zatvaraju, druga osoba vidi da nailazi treća osoba koja želi da uđe.
			-- Ona pritiska dugme za ponovno otvaranje vrata i treća osoba ulazi.
			sBUTTONS <= "00000001";
			wait for 2 * iCLK_PERIOD;
			sBUTTONS <= "00000000";
			wait for 7 * iCLK_PERIOD; -- odlazak do prizemlja, otvaranje i pocetak zatvaranja
			
			sOPEN <= '1';
			wait for 2 * iCLK_PERIOD;
			sOPEN <= '0';
			wait for 9 * iCLK_PERIOD; -- ponovno otvaranje i zatvaranje
			
			-- Zajedno se voze na drugi sprat.
			sBUTTONS <= "01000000";
			wait for 2 * iCLK_PERIOD;
			sBUTTONS <= "00000000";
			wait for 12 * iCLK_PERIOD;
			
			-- Sistem resetovati do kraja simulacije.
			sRST <= '1';
			
		wait;
		end process;

end architecture;