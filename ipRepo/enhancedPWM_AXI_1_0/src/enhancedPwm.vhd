----------------------------------------------------------------------------------
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.basicBuildingBlocks_package.all;

entity enhancedPwm is
    PORT ( clk, resetn, enb : in  STD_LOGIC;
           dutyCycle : in STD_LOGIC_VECTOR(8 downto 0);
           rollOver, pwmSignal: out STD_LOGIC;
           pwmCount : out STD_LOGIC_VECTOR (7 downto 0)
	);		   
end enhancedPwm;

architecture structure of enhancedPwm is
    signal dutyCycle_int: STD_LOGIC_VECTOR(8 downto 0);
    signal pwmCount_int: STD_LOGIC_VECTOR(7 downto 0);
    signal dutyGreaterCnt: STD_LOGIC;
    signal countControl: STD_LOGIC_VECTOR(1 downto 0);
    signal pwmCount9bit: STD_LOGIC_VECTOR(8 downto 0);
    signal E255: STD_LOGIC;
    
begin
    
    pwmCount <= pwmCount_int;
    pwmCount9bit <= '0' & pwmCount_int;
    countControl <= "00" when enb = '0' and resetn = '1' else
                    "01" when enb = '1' and E255 = '1' and resetn = '1' else
                    "10" when enb = '1' and E255 = '0' and resetn = '1' else
                    "11";
    rollOver <= E255;

    periodCount : genericCounter
        generic map(N => 8)
        port map (d => x"00",
                  q => pwmCount_int,
                  c => countControl,
                  clk => clk,
                  resetn => resetn
                  );
                  
    dutyCompare : genericCompare
        generic map (N => 9)
        port map (x => dutyCycle_int,
                  y => pwmCount9bit,
                  g => dutyGreaterCnt,
                  l => open,
                  e => open
                  );
                  
     -- DFF Instantiation             
    process(clk)
     begin 
        if(rising_edge(clk)) then
            if(resetn = '0') then 
                pwmSignal <= '0';
            else 
                pwmSignal <= dutyGreaterCnt; 
            end if;
        end if;       
    end process;
    
    rollOverCompare : genericCompare 
        generic map (N => 8)
        port map (x => x"FF",
                  y => pwmCount_int,
                  g => open,
                  l => open,
                  e => E255
                  );
                  
    dutyRegister : genericRegister
        generic map (N => 9)
        port map (clk => clk,
                  resetn => resetn,
                  d => dutyCycle,
                  load => E255,
                  q => dutyCycle_int
                  );
   
end structure;
