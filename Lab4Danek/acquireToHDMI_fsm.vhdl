--------------------------------------------------------------------
-- Name:	Chris Coulston
-- Date:	Feb 3, 2015
-- File:	acquireToHDMI_fsm.vhdl
-- HW:	Lab2
--	Crs:	ECE 383
--
-- Purp: The control unit for the audio O'scope
--
-- Documentation:	No help, though I used an example from my Digital
--						Design text book.
--
-- Academic Integrity Statement: I certify that, while others may have 
-- assisted me in brain storming, debugging and validating this program, 
-- the program itself is my own work. I understand that submitting code 
-- which is the work of other individuals is a violation of the honor   
-- code.  I also understand that if I knowingly give my original work to 
-- another individual is also a violation of the honor code. 
------------------------------------------------------------------------- 
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.acquireToHDMI_package.all;					-- include your library here with added components ac97, ac97cmd


entity acquireToHDMI_fsm is
    PORT (  clk : in  STD_LOGIC;
            resetn : in  STD_LOGIC;
            sw: in STD_LOGIC_VECTOR(SW_WIDTH - 1 downto 0);
            cw: out STD_LOGIC_VECTOR (CW_WIDTH - 1 downto 0)
            );
end acquireToHDMI_fsm;

architecture Behavioral of acquireToHDMI_fsm is

	signal state: state_type;	-- define the state_type in your package file	
	
	signal FORCED_MODE_SW, SINGLE_AQ_SW : STD_LOGIC;
	signal BUSY_SW : STD_LOGIC;
	signal STORE_SW, FULL_SW : STD_LOGIC;
	signal CH2_TRIG_SW, CH1_TRIG_SW : STD_LOGIC;
	signal SAMPLE_SW, LONG_SW, SHORT_SW : STD_LOGIC;
	
	-- for ila
	signal state_dbg : std_logic_vector(4 downto 0);
	signal reset_n : std_logic_vector(0 downto 0);
	signal clk_dbg : std_logic_vector(0 downto 0);
	signal cw_dbg: std_logic_vector(21 downto 0);
	
begin
    
    -- for ila
    reset_n(0) <= resetn;
    clk_dbg(0) <= clk;
    
    debugILA : ila_0
        PORT MAP (
                    clk => clk,
                    probe0 => state_dbg,
                    probe1 => sw,
                    probe2 => reset_n,
                    probe3 => clk_dbg,
                    probe4 => cw_dbg
                    );
    
    
    FORCED_MODE_SW <= sw(FORCED_MODE_SW_BIT_INDEX);
    SINGLE_AQ_SW <= sw(SINGLE_ACQUIRE_SW_BIT_INDEX);
    
    BUSY_SW <= sw(AN7606_BUSY_SW_BIT_INDEX);
    
    STORE_SW <= sw(STORE_INTO_BRAM_SW_BIT_INDEX);
    FULL_SW <= sw(FULL_BRAM_SW_BIT_INDEX);
    CH2_TRIG_SW <= sw(CH2_TRIGGER_SW_BIT_INDEX);
    CH1_TRIG_SW <= sw(CH1_TRIGGER_SW_BIT_INDEX);
    SAMPLE_SW <= sw(SAMPLE_RATE_SW_BIT_INDEX);
    LONG_SW <= sw(LONG_SW_BIT_INDEX);
    SHORT_SW <= sw(SHORT_SW_BIT_INDEX);
    
	-------------------------------------------------------------------------------
	-------------------------------------------------------------------------------
	state_proces: process(clk)  
	begin
		if (rising_edge(clk)) then
			if (resetn = '0') then 
			    state_dbg <= "00000";
				state <= RESET_STATE;
			else 
				case state is				
					when RESET_STATE =>
		                  state_dbg <= "00000";
						  state <= LONG_DELAY_STATE;
						  
				    when LONG_DELAY_STATE =>
				        state_dbg <= "00001";
				        if (LONG_SW = '1') then
				            state <= RESET_AD7606_STATE;
				        end if;
				        
				    when RESET_AD7606_STATE =>
				        state_dbg <= "00010";
				        if (SHORT_SW = '1') then
				            state <= WAIT_FORCED_STATE;
				        end if;
				        
				    when WAIT_FORCED_STATE =>
				        state_dbg <= "00011";
				        if (SINGLE_AQ_SW = '1') then
				            state <= SET_STORE_FLAG_STATE;
				        elsif (FORCED_MODE_SW = '0') then
				            state <= CLEAR_STORE_FLAG_STATE;				        
				        end if;
				        
				    when SET_STORE_FLAG_STATE =>
				        state_dbg <= "00100";
				        state <= BEGIN_CONVERSION_STATE;
				        
				    when CLEAR_STORE_FLAG_STATE => 
				        state_dbg <= "00101";
				        state <= BEGIN_CONVERSION_STATE;
				        
				    when BEGIN_CONVERSION_STATE =>
				        state_dbg <= "00110";
				        state <= ASSERT_CONVST_STATE;
				        
				    when ASSERT_CONVST_STATE =>
				        state_dbg <= "00111";
				        if (SHORT_SW = '1') then
				            state <= BUSY_0_STATE;
				        end if;
				        
				    when BUSY_0_STATE => 
				        state_dbg <= "01000";
				        if (BUSY_SW = '1') then
				            state <= BUSY_1_STATE;
				        end if;
				        
				    when BUSY_1_STATE =>
				        state_dbg <= "01001";
				        if (BUSY_SW = '0') then
				            state <= READ_CH1_LOW_STATE;
				        end if;
				        
				    when READ_CH1_LOW_STATE =>
				        state_dbg <= "01010";
				        if (STORE_SW = '0' and SHORT_SW = '1') then
				            state <= WRITE_CH1_TRIGGER_STATE;
				        elsif (STORE_SW = '1' and SHORT_SW = '1') then
				            state <= WRITE_CH1_BRAM_STATE;
				        end if;
				        
				    when WRITE_CH1_TRIGGER_STATE =>
				        state_dbg <= "01011";
				        state <= READ_CH1_HIGH_STATE;
				        
				    when WRITE_CH1_BRAM_STATE =>
				        state_dbg <= "01100";
				        state <= READ_CH1_HIGH_STATE;
				        
				    when READ_CH1_HIGH_STATE =>
				        state_dbg <= "01101";
				        if (SHORT_SW = '1') then
				            state <= RESET_SHORT_STATE;
				        end if;
				        
				    when RESET_SHORT_STATE =>
				        state_dbg <= "01110";
				        state <= READ_CH2_LOW_STATE;
				        
				    when READ_CH2_LOW_STATE =>
				        state_dbg <= "01111";
				        if (STORE_SW = '0' and SHORT_SW = '1') then
				            state <= WRITE_CH2_TRIGGER_STATE;
				        elsif (STORE_SW = '1' and SHORT_SW = '1') then
				            state <= WRITE_CH2_BRAM_STATE;
				        end if;
				        
				    when WRITE_CH2_TRIGGER_STATE =>
				        state_dbg <= "10000";
				        state <= READ_CH2_HIGH_STATE;
				        
				    when WRITE_CH2_BRAM_STATE =>
				        state_dbg <= "10001";
				        state <= READ_CH2_HIGH_STATE;
				        
				    when READ_CH2_HIGH_STATE =>
				        state_dbg <= "10010";
				        state <= WAIT_INTERVAL_STATE;
				        
				    when WAIT_INTERVAL_STATE =>
				        state_dbg <= "10011";
				        -- check if end of sample interval
				        if (SAMPLE_SW = '1') then
				            -- check if finished taking a screen's worth of data
				            if (FULL_SW = '1') then
				                state <= BRAM_FULL_STATE;
				            -- in the middle of taking a screen of data (both modes) or wating for a valid trigger (trigger mode only) 
				            elsif (FULL_SW = '0') then
				                -- if in forced mode or we haven't detected a trigger or we haven't finished filling the BRAM on a known good sample
				                if (FORCED_MODE_SW = '1' or (CH1_TRIG_SW = '0' and CH2_TRIG_SW = '0') or STORE_SW = '1') then
				                    state <= BEGIN_CONVERSION_STATE;
				                -- if we aren't in forced mode and we detected a trigger and we aren't in the middle of filling the BRAM
				                elsif (FORCED_MODE_SW = '0' and (CH1_TRIG_SW = '1' or CH2_TRIG_SW = '1') and STORE_SW = '0') then
				                    state <= SET_STORE_FLAG_STATE;
				                end if;
				            end if;
				        end if;
				        
				        when BRAM_FULL_STATE =>
				            state_dbg <= "10100";
				             if (FORCED_MODE_SW = '1') then
				                state <= WAIT_FORCED_STATE;
				             elsif (FORCED_MODE_SW = '0') then
				                state <= CLEAR_STORE_FLAG_STATE;
				             end if;
				        				            
				end case;
			end if;
		end if;
	end process;

	-------------------------------------------------------------------------------
    -- Dedicated Control Word spreadsheet
    -------------------------------------------------------------------------------
	output_process: process (state)
	begin
	    -- note: to change the sampling rate, just changed bits 4 and 5 across all rows
		case state is		
            when RESET_STATE  =>                cw_dbg <= '1'&'0'&'0'&'0'&'0'&'0'&'0'&'0'&'1'&'1'&'1'&'0'&"11"&"11"&"11"&"11"&"11";
            when LONG_DELAY_STATE  =>           cw_dbg <= '0'&'0'&'0'&'0'&'0'&'0'&'0'&'0'&'1'&'1'&'1'&'0'&"00"&"00"&"11"&"10"&"01";
            when RESET_AD7606_STATE  =>         cw_dbg <= '0'&'0'&'0'&'0'&'0'&'0'&'0'&'0'&'1'&'1'&'1'&'1'&"00"&"00"&"11"&"01"&"10";
            when WAIT_FORCED_STATE  =>          cw_dbg <= '0'&'0'&'0'&'0'&'0'&'0'&'0'&'0'&'1'&'1'&'1'&'0'&"00"&"01"&"11"&"00"&"00";
            when SET_STORE_FLAG_STATE  =>       cw_dbg <= '0'&'1'&'0'&'0'&'0'&'0'&'0'&'0'&'1'&'1'&'1'&'0'&"01"&"01"&"11"&"00"&"00";
            when CLEAR_STORE_FLAG_STATE  =>     cw_dbg <= '1'&'0'&'0'&'0'&'0'&'0'&'0'&'0'&'1'&'1'&'1'&'0'&"01"&"01"&"11"&"00"&"00";
            when BEGIN_CONVERSION_STATE  =>     cw_dbg <= '0'&'0'&'0'&'0'&'1'&'1'&'0'&'0'&'1'&'1'&'1'&'0'&"00"&"01"&"11"&"00"&"01";
            when ASSERT_CONVST_STATE  =>        cw_dbg <= '0'&'0'&'0'&'0'&'1'&'0'&'0'&'0'&'0'&'1'&'1'&'0'&"00"&"10"&"11"&"00"&"10";
            when BUSY_0_STATE  =>               cw_dbg <= '0'&'0'&'0'&'0'&'1'&'0'&'0'&'0'&'1'&'1'&'1'&'0'&"00"&"10"&"11"&"00"&"00";
            when BUSY_1_STATE  =>               cw_dbg <= '0'&'0'&'0'&'0'&'1'&'0'&'0'&'0'&'1'&'1'&'1'&'0'&"00"&"10"&"11"&"00"&"01";
            when READ_CH1_LOW_STATE  =>         cw_dbg <= '0'&'0'&'0'&'0'&'0'&'0'&'0'&'0'&'1'&'0'&'0'&'0'&"00"&"10"&"11"&"00"&"10";
            when WRITE_CH1_TRIGGER_STATE  =>    cw_dbg <= '0'&'0'&'0'&'1'&'1'&'0'&'0'&'0'&'1'&'0'&'0'&'0'&"00"&"10"&"11"&"00"&"01";
            when WRITE_CH1_BRAM_STATE  =>       cw_dbg <= '0'&'0'&'0'&'0'&'1'&'0'&'0'&'1'&'1'&'0'&'0'&'0'&"00"&"10"&"11"&"00"&"01";
            when READ_CH1_HIGH_STATE  =>        cw_dbg <= '0'&'0'&'0'&'0'&'1'&'0'&'0'&'0'&'1'&'1'&'0'&'0'&"00"&"10"&"11"&"00"&"10";
            when RESET_SHORT_STATE  =>          cw_dbg <= '0'&'0'&'0'&'0'&'1'&'0'&'0'&'0'&'1'&'1'&'0'&'0'&"00"&"10"&"11"&"00"&"01";
            when READ_CH2_LOW_STATE  =>         cw_dbg <= '0'&'0'&'0'&'0'&'1'&'0'&'0'&'0'&'1'&'0'&'0'&'0'&"00"&"10"&"11"&"00"&"10";
            when WRITE_CH2_TRIGGER_STATE  =>    cw_dbg <= '0'&'0'&'1'&'0'&'1'&'0'&'0'&'0'&'1'&'0'&'0'&'0'&"00"&"10"&"11"&"00"&"01";
            when WRITE_CH2_BRAM_STATE  =>       cw_dbg <= '0'&'0'&'0'&'0'&'1'&'0'&'1'&'0'&'1'&'0'&'0'&'0'&"00"&"10"&"11"&"00"&"01";
            when READ_CH2_HIGH_STATE  =>        cw_dbg <= '0'&'0'&'0'&'0'&'1'&'0'&'0'&'0'&'1'&'1'&'1'&'0'&"10"&"10"&"11"&"00"&"10";
            when WAIT_INTERVAL_STATE  =>        cw_dbg <= '0'&'0'&'0'&'0'&'0'&'0'&'0'&'0'&'1'&'1'&'1'&'0'&"00"&"10"&"11"&"00"&"00";
            when BRAM_FULL_STATE  =>            cw_dbg <= '0'&'0'&'0'&'0'&'0'&'0'&'0'&'0'&'1'&'1'&'1'&'0'&"01"&"01"&"11"&"00"&"01";
		end case;
		cw <= cw_dbg;
	end process;	                       

end Behavioral;



