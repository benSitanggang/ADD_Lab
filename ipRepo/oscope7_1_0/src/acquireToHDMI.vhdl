--//////////Top Level for signal Acquisition /////////////////////////////--
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.acquireToHDMI_package.all;					-- include your library here with added components ac97, ac97cmd
use work.scopeToHDMI_Package.all;					-- include your library here with added components ac97, ac97cmd
use work.basicBuildingBlocks_package.all;					-- include your library here with added components ac97, ac97cmd


entity acquireToHDMI is
    PORT ( clk : in  STD_LOGIC;
           resetn : in  STD_LOGIC;
		   btn: in	STD_LOGIC_VECTOR(2 downto 0);
		   triggerCh1, triggerCh2: out STD_LOGIC;		   
		   conversionPlusReadoutTime: out STD_LOGIC;
		   sampleTimerRollover: out STD_LOGIC;
		 
		   an7606data: in STD_LOGIC_VECTOR(15 downto 0);
		   an7606convst, an7606cs, an7606rd, an7606reset: out STD_LOGIC;
		   an7606od: out STD_LOGIC_VECTOR(2 downto 0);
		   an7606busy : in STD_LOGIC;
		   
		   tmdsDataP : out  STD_LOGIC_VECTOR (2 downto 0);
           tmdsDataN : out  STD_LOGIC_VECTOR (2 downto 0);
           tmdsClkP : out STD_LOGIC;
           tmdsClkN : out STD_LOGIC;
           hdmiOen:    out STD_LOGIC;
           

           triggerVolt: in STD_LOGIC_VECTOR(15 downto 0);
		   axiCtrl: in STD_LOGIC_VECTOR(31 downto 0);	
		   sampleData: out STD_LOGIC_VECTOR(15 downto 0);
		   dataReadyFlag: out STD_LOGIC_VECTOR(0 downto 0)
	
		   );   
end acquireToHDMI;

architecture behavior of acquireToHDMI is
    
    signal cw: STD_LOGIC_VECTOR(CW_WIDTH -1 downto 0);
    signal sw: STD_LOGIC_VECTOR(SW_WIDTH -1 downto 0);
    signal forcedMode: STD_LOGIC;
    signal buttonActivity, prevBtn, currBtn: STD_LOGIC_VECTOR(2 downto 0);
    signal triggerPix: STD_LOGIC_VECTOR(VIDEO_WIDTH_IN_BITS-1 downto 0);
    signal axiCounterControl: STD_LOGIC_VECTOR(1 downto 0);
    signal axiCountOut: STD_LOGIC_VECTOR(6 downto 0);
    signal e63: STD_LOGIC_VECTOR(0 downto 0);
    signal sampleDataIn: STD_LOGIC_VECTOR(15 downto 0);
    signal bramWCtrl: STD_LOGIC_VECTOR(0 downto 0);   	
    signal ch1Data16bitSLV, ch2Data16bitSLV: STD_LOGIC_VECTOR(15 downto 0);
    signal ch1WriteAuthority, ch2WriteAuthority: STD_LOGIC;

begin

    conversionPlusReadoutTime <= cw(CONVERSION_PLUS_READOUT_CW_BIT_INDEX);
    
    an7606convst <= cw(CONVST_CW_BIT_INDEX);    
    an7606od <= "000"; 
    an7606reset <= cw(RESET_AD7606_CW_BIT_INDEX);
    an7606cs <= cw(CS_CW_BIT_INDEX);
    an7606rd <= cw(RD_CW_BIT_INDEX);
    sw(BUSY_SW_BIT_INDEX) <= an7606busy;

    ------------------------------------------------------------------------------
    -- Button Process
    ------------------------------------------------------------------------------
    --btn(0) is single
    --btn(1) is forced mode select 
    process(clk)
    begin
        if rising_edge(clk) then
            if resetn = '0' then
               forcedMode  <= '1';
               buttonActivity <= "000";
               CurrBtn <= "111";
               prevBtn <= "111";
            else
               currBtn <= btn;
               prevBtn <= currBtn;
               buttonActivity <= currBtn and not prevBtn;
               forcedMode <= buttonActivity(1) xor forcedMode; -- toggle forced mode on button press
            end if;
        end if;
        
    end process;

    
    sw(SINGLE_SW_BIT_INDEX) <= buttonActivity(0);
    sw(FORCED_MODE_SW_BIT_INDEX) <= forcedMode;
    triggerCh1 <= sw(CHANNEL_1_TRIG_SW_BIT_INDEX);
    triggerCh2 <= sw(CHANNEL_2_TRIG_SW_BIT_INDEX);
    
    triggerPix <=std_logic_vector(to_unsigned(640, VIDEO_WIDTH_IN_BITS)); -- default trigger pixel location, can be modified to be dynamic if needed);
 	datapath_inst: acquireToHDMI_datapath 
        port Map(
            clk => clk,
            resetn => resetn,
            cw => cw(CW_WIDTH - 1 downto 0),
            sw => sw(DATAPATH_SW_WIDTH - 1 downto 0),
            an7606Data => an7606data,
            triggerVolt16bitSigned => signed(triggerVolt), -- not used in this top level, can be connected to a signal if needed
            triggerTimePixel => triggerPix, 
            ch1Data16bitSLV => ch1Data16bitSLV,
            ch2Data16bitSLV => ch2Data16bitSLV,
            tmdsDataP => tmdsDataP,
            tmdsDataN => tmdsDataN,
            tmdsClkP => tmdsClkP,
            tmdsClkN => tmdsClkN,
            hdmiOen => hdmiOen
	);
                
	control_inst: acquireToHDMI_fsm 
	   PORT MAP ( 
            clk => clk,
            resetn => resetn,
            sw => sw,
            cw => cw);

    -- Channel Write Authority
    ch1WriteAuthority <= '1' when axiCtrl(1) = '0' and (cw(DATA_STORAGE_CH1_WRITE_CW_BIT_INDEX) = '1' 
                         or cw(TRIG_CH1_WRITE_CW_BIT_INDEX) = '1') else
                         '0';
                         
    ch2WriteAuthority <= '1' when axiCtrl(1) = '1' and (cw(DATA_STORAGE_CH2_WRITE_CW_BIT_INDEX) = '1' 
                         or cw(TRIG_CH2_WRITE_CW_BIT_INDEX) = '1') else
                         '0';
       
   
    -- counter control for axi bram counter
    axicounterControl <= "11" when axiCtrl(0) = '1' else 
                        "00" when axiCtrl(0) = '0' and e63 = "1" else 
                        "10" when axiCtrl(0) = '0' and e63 = "0" and (ch1WriteAuthority = '1' or ch2WriteAuthority = '1') else
                        "00";
   
    axiCounter: genericCounter
        generic map(7)
        PORT MAP(
            clk => clk,
            resetn => resetn,
            c => axicounterControl,
            d => (others => '0'),
            q => axiCountOut
        );
    
    axiCompare: genericCompare
        generic map(7)
        PORT MAP(
            x => axiCountOut,
            y => "1000000",
            e => e63(0),
            g => open,
            l => open
        );
    channelSel: genericMux2x1
        generic map(16)
        PORT MAP(
            s => axiCtrl(1),
            y0 => ch1Data16bitSLV,
            y1 => ch2Data16bitSLV,
            f => sampleDataIn
        );
    dataReadFlagReg: flagRegister
        generic map(1)
        PORT MAP(
            clk => clk,
            resetn => resetn,
            set => e63,
            clear => axiCtrl(2 downto 2),
            Q => dataReadyFlag(0 downto 0)
        );
    
    bramWCtrl <= "1" when axiCtrl(0) = '0' and e63 = "0" and (ch1WriteAuthority = '1' or ch2WriteAuthority = '1') else
                 "0";
    axiBRAM: blk_mem_gen_1
        PORT MAP(
            clka => clk,
            ena => '1',
            wea => bramWCtrl,
            addra => axiCountOut(5 downto 0),
            dina => an7606data,
            clkb => clk,
            enb => '1',
            addrb => axiCtrl(8 downto 3),
            doutb => sampleData
    );
end behavior;
