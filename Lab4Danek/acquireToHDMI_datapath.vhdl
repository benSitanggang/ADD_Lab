--------------------------------------------------------------------
-- Name:	Chris Coulston
-- Date:	Feb 3, 2015
-- Modified:	Sept 2022
-- File:	acquireToHDMI_Datapath.vhdl
-- HW:		Lab 3
-- Crs:		ECE 383 and EENG 484
--
-- Purp: The complete datapath for the audio O'scope
--
-- Documentation:	No help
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

use work.acquireToHDMI_Package.all;			
use work.basicBuildingBlocks_package.all;		
use work.scopeToHdmi_package.all;

entity acquireToHDMI_datapath is
    PORT ( clk : in  STD_LOGIC;
           resetn : in  STD_LOGIC;
		   cw : in STD_LOGIC_VECTOR(CW_WIDTH -1 downto 0);
		   sw : out STD_LOGIC_VECTOR(DATAPATH_SW_WIDTH - 1 downto 0);
		   an7606data: in STD_LOGIC_VECTOR(15 downto 0);

           triggerVolt16bitSigned: in SIGNED(15 downto 0);
		   triggerTimePixel: in STD_LOGIC_VECTOR(VIDEO_WIDTH_IN_BITS-1 downto 0);
		   ch1Data16bitSLV, ch2Data16bitSLV: out STD_LOGIC_VECTOR(15 downto 0);
		   
		   tmdsDataP : out  STD_LOGIC_VECTOR (2 downto 0);
           tmdsDataN : out  STD_LOGIC_VECTOR (2 downto 0);
           tmdsClkP : out STD_LOGIC;
           tmdsClkN : out STD_LOGIC;
           hdmiOen:    out STD_LOGIC
		   );
end acquireToHDMI_datapath;

architecture behavior of acquireToHDMI_datapath is

    signal storeIntoBramFlag: STD_LOGIC;

    signal pixelH, pixelV : STD_LOGIC_VECTOR(VIDEO_WIDTH_IN_BITS - 1 downto 0);
    signal hsynch, vsynch, vde : STD_LOGIC;
    
    signal trigVscr : STD_LOGIC_VECTOR(VIDEO_WIDTH_IN_BITS - 1 downto 0);
    signal ch1, ch2 : STD_LOGIC;
    signal r, g, b : STD_LOGIC_VECTOR(7 downto 0);
    
    signal reset : STD_LOGIC;
    
    signal wrAddr, rdAddr, ch1VPixel, ch2VPixel : STD_LOGIC_VECTOR(VIDEO_WIDTH_IN_BITS - 1 downto 0);
    signal ch1BramOut, ch2BramOut : STD_LOGIC_VECTOR(15 downto 0);
        
    signal shortCount : STD_LOGIC_VECTOR(SHORT_DELAY_50Mhz_CONST_WIDTH - 1 downto 0);
    signal longCount : STD_LOGIC_VECTOR(LONG_DELAY_50Mhz_CONST_WIDTH - 1 downto 0);
    signal sampleCount : STD_LOGIC_VECTOR(31 downto 0);
    signal sampleRate : STD_LOGIC_VECTOR(31 downto 0);
    
    signal videoClk, videoClk5x, clkLocked: STD_LOGIC;
    
begin

    -- Simple SR Latch to assist FSM
    process(clk)
    begin
        if(rising_edge(clk)) then
            if(resetn ='0') then
                storeIntoBramFlag <= '0';
            elsif (cw(SET_STORE_FLAG_CW_BIT_INDEX) = '1') then
                storeIntoBramFlag <= '1';
            elsif (cw(CLEAR_STORE_FLAG_CW_BIT_INDEX) = '1') then
                storeIntoBramFlag <= '0';
            end if;
        end if;
    end process;

    sw(STORE_INTO_BRAM_SW_BIT_INDEX) <= storeIntoBramFlag;
    
    videoSigGen: videoSignalGenerator
        PORT MAP (
                    clk => videoClk,
                    resetn => resetn,
                    pixelHorz => pixelH,
                    pixelVert => pixelV,
                    hs => hsynch,
                    vs => vsynch,
                    de => vde
                    );
    
    scope_Face : scopeFace
        PORT MAP (
                    clk => videoClk,
                    resetn => resetn,
                    pixelH => pixelH,
                    pixelV => pixelV,
                    triggerTime => triggerTimePixel,
                    triggerVolt => trigVscr,
                    ch1 => ch1,
                    ch1enb => '1',
                    ch2 => ch2,
                    ch2enb => '1',
                    red => r,
                    green => g,
                    blue => b
                    );
    
    reset <= not resetn;
    hdmi_inst : hdmi_tx_0
        PORT MAP (
                    pix_clk => videoClk,
                    pix_clkx5 => videoClk5x,
                    pix_clk_locked => clkLocked,
                    rst => reset,
                    red => r,
                    green => g,
                    blue => b,
                    hsync => hsynch,
                    vsync => vsynch,
                    vde => vde,
                    aux0_din => "0000",
                    aux1_din => "0000",
                    aux2_din => "0000",
                    ade => '0',
                    TMDS_DATA_P => tmdsDataP,
                    TMDS_DATA_N => tmdsDataN,
                    TMDS_CLK_P => tmdsClkP,
                    TMDS_CLK_N => tmdsClkn
                    );
    hdmiOen <= '1';
    
    rdAddr <= STD_LOGIC_VECTOR(unsigned(pixelH) - unsigned(L_EDGE));
    AddrCounter : genericCounter
        GENERIC MAP (VIDEO_WIDTH_IN_BITS)
        PORT MAP (
                    clk => clk,
                    resetn => resetn,
                    c => cw(DATA_STORAGE_COUNTER_1_CW_BIT_INDEX downto DATA_STORAGE_COUNTER_0_CW_BIT_INDEX),
                    d => (others => '0'),
                    q => wrAddr
                    );
    
    AddrCompare : genericCompare
        GENERIC MAP (VIDEO_WIDTH_IN_BITS)
        PORT MAP (
                    x => wrAddr,
                    y => WIDTH,
                    g => sw(FULL_BRAM_SW_BIT_INDEX),
                    e => open,
                    l => open
                    );
                    
    -- CH1
    Ch1BRAM : blk_mem_gen_0
        PORT MAP (
                    addra => wrAddr,
                    clka => clk,
                    dina => an7606data,
                    ena => '1',
                    wea => cw(DATA_STORAGE_CH1_WRITE_CW_BIT_INDEX downto DATA_STORAGE_CH1_WRITE_CW_BIT_INDEX),
                    addrb => rdAddr,
                    clkb => videoClk,
                    doutb => ch1BramOut,
                    enb => '1'
                    );
    
    ch1Conversion : TwosToPixel
        GENERIC MAP (VIDEO_WIDTH_IN_BITS)
        PORT MAP (
                    TwosData => ch1BramOut,
                    PixelValue => ch1VPixel
                    );
    
    ch1PixelVCompare : genericCompare
        GENERIC MAP (VIDEO_WIDTH_IN_BITS)
        PORT MAP (
                    x => pixelV,
                    y => ch1VPixel,
                    g => open,
                    e => ch1,
                    l => open
                    );
                    
    -- Ch2
    Ch2BRAM : blk_mem_gen_0
        PORT MAP (
                    addra => wrAddr,
                    clka => clk,
                    dina => an7606data,
                    ena => '1',
                    wea => cw(DATA_STORAGE_CH2_WRITE_CW_BIT_INDEX downto DATA_STORAGE_CH2_WRITE_CW_BIT_INDEX),
                    addrb => rdAddr,
                    clkb => videoClk,
                    doutb => ch2BramOut,
                    enb => '1'
                    );
    
    ch2Conversion : TwosToPixel
        GENERIC MAP (VIDEO_WIDTH_IN_BITS)
        PORT MAP (
                    TwosData => ch2BramOut,
                    PixelValue => ch2VPixel
                    );
    
    ch2PixelVCompare : genericCompare
        GENERIC MAP (VIDEO_WIDTH_IN_BITS)
        PORT MAP (
                    x => pixelV,
                    y => ch2VPixel,
                    g => open,
                    e => ch2,
                    l => open
                    );
    
    -- ch1 Trigger
    ch1Trig : VoltTrigger
        GENERIC MAP (16)
        PORT MAP (
                    clk => clk,
                    resetn => resetn,
                    cw => cw(TRIG_CH1_WRITE_CW_BIT_INDEX),
                    an7606data => an7606data,
                    trigVoltSgn => std_logic_vector(triggerVolt16bitSigned),
                    Data16bitSLV => ch1Data16bitSLV,
                    sw => sw(CH1_TRIGGER_SW_BIT_INDEX)
                    );
    
    -- ch2 Trigger
    ch2Trig : VoltTrigger
        GENERIC MAP (16)
        PORT MAP (
                    clk => clk,
                    resetn => resetn,
                    cw => cw(TRIG_CH2_WRITE_CW_BIT_INDEX),
                    an7606data => an7606data,
                    trigVoltSgn => std_logic_vector(triggerVolt16bitSigned),
                    Data16bitSLV => ch2Data16bitSLV,
                    sw => sw(CH2_TRIGGER_SW_BIT_INDEX)
                    );
    
    -- short
    shortCounter : genericCounter
        GENERIC MAP (SHORT_DELAY_50Mhz_CONST_WIDTH)
        PORT MAP (
                    clk => clk,
                    resetn => resetn,
                    c => cw(SHORT_DELAY_COUNTER_1_CW_BIT_INDEX downto SHORT_DELAY_COUNTER_0_CW_BIT_INDEX),
                    d => (others => '0'),
                    q => shortCount
                    );
    
    shortCompare : genericCompare
        GENERIC MAP (SHORT_DELAY_50Mhz_CONST_WIDTH)
        PORT MAP (
                    x => shortCount,
                    y => SHORT_DELAY_50Mhz_COUNTS,
                    g => open,
                    e => sw(SHORT_SW_BIT_INDEX),
                    l => open
                    );
                    
    -- long
    longCounter : genericCounter
        GENERIC MAP (LONG_DELAY_50Mhz_CONST_WIDTH)
        PORT MAP (
                    clk => clk,
                    resetn => resetn,
                    c => cw(LONG_DELAY_COUNTER_1_CW_BIT_INDEX downto LONG_DELAY_COUNTER_0_CW_BIT_INDEX),
                    d => (others => '0'),
                    q => longCount
                    );
    
    longCompare : genericCompare
        GENERIC MAP (LONG_DELAY_50Mhz_CONST_WIDTH)                
        PORT MAP (
                    x => longCount,
                    y => LONG_DELAY_50Mhz_COUNTS,
                    g => open,
                    e => sw(LONG_SW_BIT_INDEX),
                    l => open
                    );
                    
    -- sampling rate
    sampleCounter : genericCounter
        GENERIC MAP (32)
        PORT MAP (
                    clk => clk,
                    resetn => resetn,
                    c => cw(SAMPLING_COUNTER_1_CW_BIT_INDEX downto SAMPLING_COUNTER_0_CW_BIT_INDEX),
                    d => (others => '0'),
                    q => sampleCount
                    );
                    
    choseRate : genericMux4x1
        GENERIC MAP (32)
        PORT MAP (
                    y3 => HIGHEST_RATE,
                    y2 => HIGH_RATE,
                    y1 => LOW_RATE,
                    y0 => LOWEST_RATE,
                    s => cw(SAMPLING_RATE_SELECT_1_CW_BIT_INDEX downto SAMPLING_RATE_SELECT_0_CW_BIT_INDEX),
                    f => sampleRate
                    );
                    
    sampleRateCompare : genericCompare
        GENERIC MAP (32)
        PORT MAP (
                    x => sampleCount,
                    y => sampleRate,
                    g => sw(SAMPLE_RATE_SW_BIT_INDEX),
                    e => open,
                    l => open
                    );
                    
    SgnToPixel : TwosToPixel
        GENERIC MAP (11)
        PORT MAP (
                    TwosData => std_logic_vector(triggerVolt16bitSigned),
                    PixelValue => trigVscr
                    );
    
    vc: clk_wiz_1
        PORT MAP (
            clk_in1 => clk,
            clk_out1 => videoClk,
            resetn => resetn,
            clk_out2 => videoClk5x,
            locked => clkLocked
            );

end behavior;
