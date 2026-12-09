/******************************************************************************
* @file    helloworld.c
* @author  Christopher Couston and Morgan Kasch
* @date    November 7, 2025
*
* @brief   Main application for controlling a custom PWM peripheral on a Zynq-7000.
*
* This file implements a UART-driven menu system to interface with the
* custom enhancedPwm IP and the Zynq's TTC (Triple Timer Counter) for interrupts.
*
* NOTE: This version is corrected for the Vitis Unified IDE (2023.2)
* by removing the obsolete init_platform() call and fixing build errors.
*
******************************************************************************/
#include <stdio.h>
#include "xil_printf.h"
#include "xparameters.h"
#include "enhancedPWM_AXI.h"
#include "oscope7.h"
#include "xuartps_hw.h"
#include "platform.h"

#include "xil_exception.h"
#include "xttcps.h"
#include "xscugic.h"

// Code for EnhancedPWM AXI interface
#define ENHANCED_PWM_BASEADDR   XPAR_ENHANCEDPWM_AXI_0_BASEADDR
#define USART_BASEADDR          XPAR_UART1_BASEADDR  
#define DUTY_CYCLE_OFFSET       0
#define PWM_COUNT_OFFSET        4

// Magic numbers 
#define TTC0_0_DEVICE_ID        0U
#define TTC0_0_INTR_ID          XPS_TTC0_0_INT_ID		// in xparameters_ps.h
#define INTC_DEVICE_ID          0U


typedef struct {
    u32 OutputHz;           /* Output frequency */
    XInterval Interval;     /* Interval value */
    u8 Prescaler;           /* Prescaler value */
    u16 Options;            /* Option settings */
} TmrCntrSetup;


#define NUM_TTC0_INDEX  1

// Added code for setting the frequency
#define SAMPLE_RATE_HZ  10000U
#define MAX_FREQ_HZ (SAMPLE_RATE_HZ/2)

// Add code for acquireToHDMI AXI interface
#define OSCOPE_BASEADDR    XPAR_OSCOPE7_0_BASEADDR
// SLV Reg 1
#define TrigVolt_Offset    4
// SLV Reg 0
#define AXICtrl_Offset     0
// SLV Reg 2
#define dataReadyFlag_Offset 8
// SLV Reg 3
#define sampleData_Offset   12

#define CTRL_RUN    0     // bit 0: 1 = start, 0 = stop collecting data
#define CTRL_CHS_SEL 1    // bit 1: 0 = channel 1, 1 = channel 2
#define CTRL_CLR_FLAG 2   // bit 2: 1 = clear flag register
// bits 3-8 are addresses for the BRAM


/* Set up routines for timer counters */
int SetupIntervalTimerWithInterrupt(void);
static int SetupInterruptSystem(u16 IntcDeviceID, XScuGic *IntcInstancePtr);
static void Ttc0IsrHander(void *CallBackRef, u32 StatusEvent);


XScuGic InterruptController;  /* Interrupt controller instance */
XTtcPs  TtcPsInst[NUM_TTC0_INDEX];  /* Number of available timer counters */

TmrCntrSetup SettingsTable[NUM_TTC0_INDEX] = {
        {10000, 0, 0, 0}
};

#define LUT_LENGTH 64


u32 dutyCycle = 0;
volatile u8 generateWave = FALSE;
volatile u32 freq = 0;
u32 volt = 0;
u32 channel = 0;
u32 chSel = 0;

u8 sinLut[LUT_LENGTH + 1] = {128, 140, 152, 165, 176, 188, 198, 208, 218, 226, 234, 240, 245, 250, 253, 254, 255, 254, 253, 250, 245, 240, 234, 226, 218, 208, 198, 188, 176, 165, 152, 140, 128, 115, 103, 90, 79, 67, 57, 47, 37, 29, 21, 15, 10, 5, 2, 1, 0, 1, 2, 5, 10, 15, 21, 29, 37, 47, 57, 67, 79, 90, 103, 115, 128};
u8 sincLut[LUT_LENGTH] = {45, 38, 32, 28, 26, 27, 30, 37, 45, 54, 62, 68, 72, 71, 66, 57, 45, 31, 18, 7, 0, 0, 7, 22, 45, 74, 108, 144, 179, 210, 234, 250, 255, 250, 234, 210, 179, 144, 108, 74, 45, 22, 7, 0, 0, 7, 18, 31, 45, 57, 66, 71, 72, 68, 62, 54, 45, 37, 30, 27, 26, 28, 32, 38,};
u8* volatile activeLUT = sinLut;

int main()
{
    u8 c;
    int Status;

    init_platform();

    Status = SetupInterruptSystem(INTC_DEVICE_ID, &InterruptController);
    if (Status != XST_SUCCESS) {
        printf("!!! SetupInterruptSystem FAILED !!!\n\r");
        return XST_FAILURE;
    }

    Status = SetupIntervalTimerWithInterrupt();
    if (Status != XST_SUCCESS) {
        printf("!!! SetupIntervalTimerWithInterrupt FAILED !!!\n\r");
        return Status;
    }

    printf("Welcome to the Enhanced PWM interface\n\r");

    while(1) {

        c=XUartPs_RecvByte(USART_BASEADDR);

        switch(c) {

        /*-------------------------------------------------
         * Reply with the help menu
         *-------------------------------------------------
         */
        case '?':
            printf("--------------------------\r\n");
            printf("PL LED4 displays the PWM output \r\n");
            printf("Disable the Enhanced PWM module by pressing PL_KEY4\r\n");
            printf("PWM Counter       %u \r\n", ENHANCEDPWM_AXI_mReadReg(ENHANCED_PWM_BASEADDR , PWM_COUNT_OFFSET));
            printf("Duty Cycle = %d\r\n", dutyCycle);
            printf("--------------------------\r\n");
            printf("?: help menu\r\n");
            printf("d: Enter a duty cycle\r\n");
            printf("f: Flush terminal\r\n");
            printf("0: read enhanced PWM registers\r\n");
            printf("1: read ttc0 index 0 registers\r\n");
            printf("s: Wave On/Off\r\n");
            printf("S: Serial Information\r\n");
            printf("p: Speed Up Waveform by 1Hz\r\n");
            printf("P: Slow Down Waveform by 1Hz\r\n");

            //new commands
            printf("w: Toggle sin/sinc\r\n");
            printf("F: Enter a frequency\r\n");
            printf("c: Capture 64 samples from a channel\r\n");
            printf("V: Enter a trigger voltage\r\n");
            break;


            /*-------------------------------------------------
             * Tell the counter to count up once
             *-------------------------------------------------
             */
        case 'd':
            dutyCycle = 0;
            printf("Enter a decimal value between 0 and 256:\r\n");
            do {
                c=XUartPs_RecvByte(USART_BASEADDR);
                if ( (c >= '0') && (c <= '9') ) {
                    dutyCycle = dutyCycle * 10 + (c-'0');
                    putchar(c);
                }

            } while (c != '\r');

            printf("\r\n");
            ENHANCEDPWM_AXI_mWriteReg(ENHANCED_PWM_BASEADDR , DUTY_CYCLE_OFFSET, dutyCycle);          // put value into slv_reg1

            printf("loaded: %d\r\n",dutyCycle);
            break;


            /*-------------------------------------------------
             * Clear the terminal window
             *-------------------------------------------------
             */
        case 'f':
            for (c=0; c<40; c++) printf("\r\n");
            break;


            /*-------------------------------------------------
             * Read the AXI register associated with the enhancedPwm component
             *-------------------------------------------------
             */
        case '0':
            printf("ENHANCED_PWM_BASEADDR registers \r\n");
            for (c=0; c<4; c++) {
                printf("M[BASEADDR + %d] = %u\r\n",4*c,ENHANCEDPWM_AXI_mReadReg(ENHANCED_PWM_BASEADDR , 4*c));
            }
            break;

            /*-------------------------------------------------
             * Read the AXI register associated with the TTC0_0 component
             *-------------------------------------------------
             */
        case '1':
            printf("XTtcPs_GetCounterValue  = %04x\r\n", XTtcPs_GetCounterValue(& TtcPsInst[TTC0_0_DEVICE_ID])  );
            printf("XTtcPs_GetInterval  = %04x\r\n", XTtcPs_GetInterval(& TtcPsInst[TTC0_0_DEVICE_ID]) );
            printf("XTtcPs_GetPrescaler     = %04x\r\n", XTtcPs_GetPrescaler(& TtcPsInst[TTC0_0_DEVICE_ID]) );
            printf("XTtcPs_GetOptions   = %04x\r\n", XTtcPs_GetOptions(& TtcPsInst[TTC0_0_DEVICE_ID]) );
            printf("TtcPsInst[TTC_TICK_DEVICE_ID].Config.InputClockHz = %u\r\n", TtcPsInst[TTC0_0_DEVICE_ID].Config.InputClockHz);
            printf("SettingsTable[0][%04u, %04x, %04x, %04x]\r\n",SettingsTable[0].OutputHz, SettingsTable[0].Interval, SettingsTable[0].Prescaler, SettingsTable[0].Options);
            break;


            /*-------------------------------------------------
             * Toggle wave generation
             *-------------------------------------------------
             */
        case 's':

            if (generateWave == TRUE) {
                generateWave = FALSE;
                printf("Wave off\r\n");
            } else {
                generateWave = TRUE;
                printf("Wave on, phase accumulator = %d\r\n", freq);
            }

            break;


        case 'S':
            printf("Serial registers\r\n");
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_CR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_MR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_IER_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_IDR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_IMR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_ISR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_BAUDGEN_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_RXTOUT_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_RXWM_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_MODEMCR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_MODEMSR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_SR_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_FIFO_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_BAUDDIV_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_FLOWDEL_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_TXWM_OFFSET));
            printf("%u ",XUartPs_ReadReg(USART_BASEADDR, XUARTPS_RXBS_OFFSET));
            printf("\r\n");
            break;
            /*-------------------------------------------------
             * Unknown character was
             *-------------------------------------------------
             */


        case 'p':
            if (freq < MAX_FREQ_HZ) {
                freq += 1;
            }
            printf("Frequency = %u Hz\r\n", (unsigned)freq);
            break;

        case 'P':
            if (freq > 0) {
                freq -= 1;
            }
            printf("Frequency = %u Hz\r\n", (unsigned)freq);
            break;

        case 'w':
            if (activeLUT == sinLut) {
                activeLUT = sincLut;
                printf("Waveform: Sinc\r\n");
            } else if (activeLUT == sincLut) {
                activeLUT = sinLut;
                printf("Waveform: Sin\r\n");
            } else {
                activeLUT = sinLut;
                printf("Entered Default\r\n");
            }
            break;

        case 'F':
            printf("Enter a frequency in Hz (0 to %u):\r\n", (unsigned)MAX_FREQ_HZ);
            u32 tempFreq = 0;    
            do {
                c = XUartPs_RecvByte(USART_BASEADDR);
                if (c >= '0' && c <= '9') {
                    tempFreq = (tempFreq * 10) + (c - '0');
                    putchar(c);
                } else if (c != '\r') {
                    printf("Invalid answer\r\n");
                    tempFreq = freq;
                    break;
                }
            } while (c!= '\r');

            printf("\r\n");
            if (tempFreq > MAX_FREQ_HZ || tempFreq < 0) {
                printf("Out of range\r\n");
            } else {
                freq = tempFreq;
                printf("Frequency = %u Hz\r\n", (unsigned)freq);
            }
            break;

        case 'c':
            channel = 0;
            printf("Channel 1 or 2:\r\n");
            do{
                c = XUartPs_RecvByte(USART_BASEADDR);
                if (c >= '0' && c <= '9') {
                    channel = (channel * 10) + (c - '0');
                    putchar(c);
                }
            } while (c != '\r');
            printf("\r\n");

            if (channel != 1 && channel != 2) {
                printf("Invalid channel\r\n");
                break;
            }

            if(channel == 2) {
                chSel = 1;
            } else {
                chSel = 0;
            }

            OSCOPE7_mWriteReg(OSCOPE_BASEADDR, AXICtrl_Offset, 5 | (chSel << 1)); //00000101
            OSCOPE7_mWriteReg(OSCOPE_BASEADDR, AXICtrl_Offset, 0 | (chSel << 1)); //00000000
            //OSCOPE7_mWriteReg(OSCOPE_BASEADDR, AXICtrl_Offset, 1); //00000001

            while(OSCOPE7_mReadReg(OSCOPE_BASEADDR, dataReadyFlag_Offset) == 0) {
                printf("I be waiting\r\n");
            }

            for (u32 i = 0; i < 64; i++) {
                // address in bits 8-3, channel in bit 1, run bit off
                OSCOPE7_mWriteReg(OSCOPE_BASEADDR, AXICtrl_Offset, (i << 3));
                printf("%d, ", (s16)OSCOPE7_mReadReg(OSCOPE_BASEADDR, sampleData_Offset));
            }
            printf("\r\n");

            OSCOPE7_mWriteReg(OSCOPE_BASEADDR, AXICtrl_Offset, 4); //00000100
            OSCOPE7_mWriteReg(OSCOPE_BASEADDR, AXICtrl_Offset, 0); //00000000

            break;

        case 'V':
            printf("Enter a trigger voltage (0 to 5000mV):\r\n");
            u32 tempVolt = 0;    
            do {
                c = XUartPs_RecvByte(USART_BASEADDR);
                if (c >= '0' && c <= '9') {
                    tempVolt = (tempVolt * 10) + (c - '0');
                    putchar(c);
                } else if (c != '\r') {
                    printf("Invalid answer\r\n");
                    tempVolt = volt;
                    break;
                }
            } while (c!= '\r');

            volt = tempVolt;
            u16 bitVolt = 0;
            printf("\r\n");
            if (tempVolt > 5000 || volt < 0) {
                printf("Out of range\r\n");
            } else {
                bitVolt = (volt * 32768) /5000;
                OSCOPE7_mWriteReg(OSCOPE_BASEADDR, TrigVolt_Offset, bitVolt);
            }
            break;

        default:
            printf("unrecognized character: %c\r\n",c);
            break;
        } // end case
    } // end while

    return 0;

} // end main



/****************************************************************************/
/**
 *
 * This function sets up the TTC0 timer with an associated ISR
 *
 * @param   None
 *
 * @return  XST_SUCCESS if everything sets up well, XST_FAILURE otherwise.
 *
 * @note        None
 *
 *****************************************************************************/
int SetupIntervalTimerWithInterrupt(void)
{
    int Status;
    TmrCntrSetup    *TimerSetup;
    XTtcPs_Config   *Config;
    XTtcPs          *TtcTimerInstPtr;


    TtcTimerInstPtr = &(TtcPsInst[TTC0_0_DEVICE_ID]);
    TimerSetup = &SettingsTable[TTC0_0_DEVICE_ID];

    /*
     * Set up appropriate options for Ticker: interval mode without
     * waveform output.
     */
    TimerSetup->Options |= (XTTCPS_OPTION_INTERVAL_MODE |
                          XTTCPS_OPTION_WAVE_DISABLE);


    Config = XTtcPs_LookupConfig(TTC0_0_DEVICE_ID);
    if (NULL == Config) {
        return XST_FAILURE;
    }

    /*
     * Initialize the device
     */
    Status = XTtcPs_CfgInitialize(TtcTimerInstPtr, Config, Config->BaseAddress);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    /*
     * Set the options
     */
    XTtcPs_SetOptions(TtcTimerInstPtr, TimerSetup->Options);

    /*
     * Timer frequency is preset in the TimerSetup structure,
     * however, the value is not reflected in its other fields, such as
     * IntervalValue and PrescalerValue. The following call will map the
     * frequency to the interval and prescaler values.
     */
    XTtcPs_CalcIntervalFromFreq(TtcTimerInstPtr, TimerSetup->OutputHz,
        &(TimerSetup->Interval), &(TimerSetup->Prescaler));

    /*
     * Set the interval and prescaler
     */
    XTtcPs_SetInterval(TtcTimerInstPtr, TimerSetup->Interval);
    XTtcPs_SetPrescaler(TtcTimerInstPtr, TimerSetup->Prescaler);


    /*
     * Connect to the interrupt controller
     */
    Status = XScuGic_Connect(&InterruptController, TTC0_0_INTR_ID,
        (Xil_ExceptionHandler)XTtcPs_InterruptHandler, (void *)TtcTimerInstPtr);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    XTtcPs_SetStatusHandler(&(TtcPsInst[TTC0_0_DEVICE_ID]), &(TtcPsInst[TTC0_0_DEVICE_ID]),
                          (XTtcPs_StatusHandler)Ttc0IsrHander);

    /*
     * Enable the interrupt for the Timer counter
     */
    XScuGic_Enable(&InterruptController, TTC0_0_INTR_ID);

    /*
     * Enable the interrupts for the tick timer/counter
     * We only care about the interval timeout.
     */
    XTtcPs_EnableInterrupts(TtcTimerInstPtr, XTTCPS_IXR_INTERVAL_MASK);

    /*
     * Start the tick timer/counter
     */
    XTtcPs_Start(TtcTimerInstPtr);

    return Status;
}



/****************************************************************************/
/**
 *
 * This function setups the interrupt system such that interrupts can occur.
 * This function is application specific since the actual system may or may not
 * have an interrupt controller.  The TTC could be directly connected to a
* processor without an interrupt controller.  The user should modify this
 * function to fit the application.
 *
 * @param   IntcDeviceID is the unique ID of the interrupt controller
 * @param   IntcInstacePtr is a pointer to the interrupt controller
 * instance.
 *
 * @return  XST_SUCCESS if successful, otherwise XST_FAILURE.
 *
 * @note        None.
 *
 *****************************************************************************/
static int SetupInterruptSystem(u16 IntcDeviceID,
        XScuGic *IntcInstancePtr)
{
    int Status;
    XScuGic_Config *IntcConfig; /* The configuration parameters of the
                                 interrupt controller */

    /*
     * Initialize the interrupt controller driver
     */
    IntcConfig = XScuGic_LookupConfig(IntcDeviceID);
    if (NULL == IntcConfig) { // <-- 2. FIXED: Changed from Config
        return XST_FAILURE;
    }

    Status = XScuGic_CfgInitialize(IntcInstancePtr, IntcConfig,
        IntcConfig->CpuBaseAddress);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    /*
     * Connect the interrupt controller interrupt handler to the hardware
     * interrupt handling logic in the ARM processor.
     */
    Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
        (Xil_ExceptionHandler) XScuGic_InterruptHandler, // <-- 3. FIXED: Removed "fsc" typo
        IntcInstancePtr);

    /*
     * Enable interrupts in the ARM
     */
    Xil_ExceptionEnable();

    return XST_SUCCESS;
}

/***************************************************************************/
/**
 *
 * This function is the handler which handles the periodic TTC0 interrupt.
 *
 * @param   CallBackRef contains a callback reference from the driver, in
 * this case it is the instance pointer for the TTC driver.
 *
 * @return  None.
 *
* @note    None.
 *
 *************************************************/
static void Ttc0IsrHander(void *CallBackRef, u32 StatusEvent)
{

    static u32 phaseAccumulator = 0;
    u32 LutIndex = 0;

    // Do ISR stuff here
    if (generateWave == TRUE) {
        phaseAccumulator += freq;
        if (phaseAccumulator >= SAMPLE_RATE_HZ) {
            phaseAccumulator -= SAMPLE_RATE_HZ;               // wrap after one period
        }
        LutIndex = (phaseAccumulator * LUT_LENGTH) / SAMPLE_RATE_HZ;   // 0 to 63
        ENHANCEDPWM_AXI_mWriteReg(ENHANCED_PWM_BASEADDR , DUTY_CYCLE_OFFSET, activeLUT[LutIndex]);
    }
}