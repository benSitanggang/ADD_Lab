// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Tue Dec  8 20:20:39 2026
// Host        : Ben_ThinkPad running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/darth/ADD_Lab/ipRepo/oscope7_1_0/src/blk_mem_gen_0/blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module blk_mem_gen_0
   (clka,
    ena,
    wea,
    addra,
    dina,
    clkb,
    enb,
    addrb,
    doutb);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [10:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [15:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_mode = "slave BRAM_PORTB" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [10:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [15:0]doutb;

  wire [10:0]addra;
  wire [10:0]addrb;
  wire clka;
  wire clkb;
  wire [15:0]dina;
  wire [15:0]doutb;
  wire ena;
  wire enb;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [15:0]NLW_U0_douta_UNCONNECTED;
  wire [10:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [10:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [15:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "11" *) 
  (* C_ADDRB_WIDTH = "11" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "1" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     4.7745 mW" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "1" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "blk_mem_gen_0.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "1" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "2048" *) 
  (* C_READ_DEPTH_B = "2048" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "16" *) 
  (* C_READ_WIDTH_B = "16" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "2048" *) 
  (* C_WRITE_DEPTH_B = "2048" *) 
  (* C_WRITE_MODE_A = "NO_CHANGE" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "16" *) 
  (* C_WRITE_WIDTH_B = "16" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_mem_gen_0_blk_mem_gen_v8_4_11 U0
       (.addra(addra),
        .addrb(addrb),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(NLW_U0_douta_UNCONNECTED[15:0]),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[10:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[10:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[15:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
gydSV72FvW4hnoyUt6yZFJHfJqjRQWPUfYIuDKP0fpjrPOkLRbJGBr4Z9msYTvoIHRlYtXJ2YMY0
d1TIQb+FK4gKsTRru9wr397OxuFBsTRf4e+ZjpYZEdsnqYWcgMSzhN4yhPvO06GyZO15y/LKBxa8
3OKwxVlOLYXhv+sxdXg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
WHB6Zbfa5Qi47krP9T4L8UnPOlr881dWx7UcYaZfNGIQQM0gadcoXbhucIpRaUuyOKxv6yhKveRN
h0l+N9+KX6rbZ6+TRhP9JAMuPhlpI7T42QtRv5zx9+m3ct5S0NMszbFaK8zeTAYra5BGP7BHmtkr
MpKfLK5sFyaTE/A7ACtAace9MwFTHDZdl9uUs4aY6KJlm6GaypKduiqkNugukJp5vlFPX/ZapJqG
KMtMhI6grhcuYb1FJrwRZ4jW7hs9HxddSdGLzsZ0HsBcO/qaCPTst+ZA0YIQfd5ULlFmPqq39FfO
p1P+2hEH2n+LycbMj5cn4Dxfqv2R8eucM78R3w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
SmAzQA1VEuJXtJi5vXa2Jg7YvRqAJs6PX9HTZ1YqrJw4VfonBW3726gJ81BjlizpMkcf/Uk5sFIK
aPedVhEs4xCIZylz7gXYDshtytOA/pXUID2qV9nXr8qfI+FydSADUF3ScYDZmlkclFqlZrGq6DQ7
da3lJAzt2h/iR+cczrA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
iAph5JWb/chMQpLPX1UoLjQDxN5l2I8McM/k2xN5wRht7HXoE6F5yV8luDjn3zkI6vnfUYo7BaI1
mogRRx+R3XcwxvhHr+lngh4+/YLVex1TFncl+kiUMAsu3M/FjFSiqGMVMdKTNLDqr35DuZJVyuiF
lTwXob/KkbQDJiJjBEoxbt+968rKRKRyJGcqIjm4mqRBdqMcgo3HOJFG74SFsWAQrxvXfBhdLSG3
OfoLfls9XDojBjp7G83k0h82g1eeWgBfydm/OcX9o48Pst93NvI4ua8WShZL8MCvRWYqWZrrjrWi
cfUjXAF5SDACjq1/OU6arz/Idz6/a7AP/jmexw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
BY49GZBxBT/gjZDPyaSWlti/sctckoR7jK6NuWdhnF9tiyNfVU7BqjjwxSnyMi0Uucv1BKHXC18h
8hQbFWnNtrq71ilURotXux7sssHlVJ2i1CsJWU18DOcBWxm2ai89uwvxDJh3TJkBJixB5KPvsDhL
lWOjTvZWPoR+Ixy+Tzo+U5Vx7z7SOakRwTrn3u7+c3vmCEBphE+HKeJExhBAoOEd0SXK5iwXaByW
D7Wb7zq6NNUmnCyaJ2BG9kGxLVsf+md7SlocuaFsYyaRZhwPyTucxIlz1tLYwcytKzx0ovoax3no
nYgzlzP/F0/PDWk9BqXgr/tuclc4EZYX0cf4ng==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qGnCvL35qO7cbUEKCL50yDv1UvezcqBz601zctKop1954QlcjemzZWZHg1zJ00nJaToNdH2S8AKX
n8hNJvbQ+x5HEGL5DoSU9m5qjXd8xxocnZ0yzuZX/dGCT8kDn3gWJR2Gz13pT+w2LQUno1fX+MsC
ehgwvjBBT6GeYjdxHi+aybQUP9AblSxX/z3vh857SGCPohEWvghOgORCHAe45YD+ZWnL62FLxMM2
c+Ozq/Au/Q4q1Yzlzcfv8Mnsvg7OqOeEamQHbuYOfdkJUuYqOwsskEWW348u7FXtsf8m7P3pZyyz
IWyTDAW4igGguMPLHfbtK/twZx8ScJQmOKzglg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Hz+6K8+wh5/fukU4ZWNDXGsq6hreSVCSPP67nA6kUz9Vpjy4TtTnOrrl1BWY0ivEC7Ldyw8VI60A
VO/WPlt409LdAZdMZGsEZ1JuTZ0m9LPcgu9CPCyoMECctmd8LHE+otY6etTmYABB9syY61rk2hrv
RgbcyT/HCK9TzWxSm+XMqvx2nvagCLkMDPh/JZv51fj2zcKaBPnxsz8rnDipaeo0fEyVRC3Y1F/V
U3RmXojBjIumPHSJkQ537dENJEIA0Ra65u8EM/+ItUn1bcryLcIbKy1xGadrHmHdHRUoRcAodO2C
B48bNVeL0VnGg8P9ACIB04lMNzn5p6A1tPOb4Q==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
YDpb+UeT0rJ543Q8wCo2xSS3gpVAT+JoStgBlV5IMjJoUOWkiOPn691FGChmDi3BTq5NxC73KHHR
1galACCjeTGq6cv+0Zc2Ocm1oobdrnSPHp7TMDr5Zle8FX6WywJCiGdoWBODggZSlbOASIK/PVfY
cZM2z60M6RSvzsi3TnYHiKYHpju8THVoSgRd6r31GcbiSy9TjjARERXan0OVc79jGuAg90mmDEEq
91eqmn6NZ9yLI2fgBjFUZbtFCpmJ8WGxOL1h39niWnRK3ZXnk8jcpnZUlxLbYTPO0Z3vVr1zrvcn
RVQloU0OLqg7M95zSs7NtX5Vzvb6jGbMehWV+WMMyxWmxL2XOwsAwPSeX2dI2r77pioY7X6VzH7f
/JxMAnq9udra3WGPsUkD1G0CvPkCC3zdxjpVaflY37ztX9UONhKtzMQa8lJc1IL8GhXRY3R9Lg2c
HIeXSGkpNNuFDqKT6Khe/6Casq+SjFJq+IH9IUtz6RUZTkbFb0Xhgm2P

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Q+63zFEYw/LeMgxa7g8g79GGvSyIKDKD8RvvC4DHDQuGObf6n9OGZX4e17v/E/+EDEwUhsWQHFDI
Lp/aH+6fNRmhu9BEWVjxq2WRrQSl4eQjfIaSOXu2dlYh3JjRJwiUp4LteVh8RFAf5t5sRQO4dRIK
x+h28yliSgibaWEAv5FaJQ1EFbNwmgedAaSYjgf2A3afBUcBh5Uy9VHbW/zRzdhhJdsVNBjZYcFy
CVLOcf1toCRp8J4U5FlnFMOzFegUbdXFQhq2VmIhPRxWjrfTk6iR4BcMEN9UMij/5IHRAeBdksyD
CqEKsyFxosbI5KVMRZ1Ln75Zipn0JdsGekHkxg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
DPUa5DLPYRWvbPnX0U412yoWvvvHyuq43DrYmDJGTK0cR5U4U6th8icYgizC1/hUAEzt19kM/hVa
zZh7bXSWACYLpcfhPY8dRTVGDZVjpbkraw0ceBryLP7jc6Jt5JdNw88tZtZpprCB7nQ25lUL82Hf
WTwL1ZqgGIvtfHhxO0JF5L5ES5giedwQ6u5ffXG3UB6ELcpQD1NvpW5lAz4mfXyvVDCAPZN581TF
tlAy79iKbPKlJ2zFn1BS2cuRIHHe2JRxwPo+0n5VD5CXVgg+lCYxTnCxI8CdyFaTumbs4IfAKwVI
wSN/btbwDUhW9hAHWHIRo+BpdJ4qeGcTDPKtsA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mf5hcf6JE6yLm0jNCQnHMVmogjLlPz6re0FwG67yvOJ3FuEorru0emIeAKEwgOoxjUYNWvcM7QAH
/UEeB2EIdjLl6glPAUda0HjtaCU2rdncVdM8k6DSMBggc4yo18Qx5F+1TD/RoBgoo0jNkMdDy6wJ
JHjqlN+R01z3yYIMQ9f2z6ZaYncbBYEp4+YAb7g1D7CSMxP5cFRpQznRpYp0JwqJfT9CHzlKgdab
8B288NxeLM66iYodiTS+GSRGLGtDWXpz9yeiuiPe6kJxae2GJyHIMSfluO/0Slc3m24DQNdbojf8
jdc0G2UnrDe5mCUTfYiDmpOWTUJOdYo0FK0N2g==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 28000)
`pragma protect data_block
X+Z3ZXTsspDHRUPqWweSm2vE8CtAuBnUQkJCtq/0a5bBD0B5jhjPhQRgKq7jkyhC3te5Kjy72CUe
2SGjos24f47lEQPNujzHmdicVRWlQefaFOs4DuAjoul6drxdTbtJ3alpwyPWnR7hS1U+LGDDXL2+
n9ek+xAQ3PBF97A9lolCvYUc+5p9r32uUIcTvx59Sz0BxNgFrFwcYRGthMzEo93saY3fQ/6FLZqW
GmWzY7Avy8vUaI4EqJSKo4EQxByvwNFT5N7K8a4j1siMNuDuGSPk9iVz7pmN6ieWHcTuJcmkI9MF
5OEp7ALyNUUGjoAhCXOwAxRBVYJyQAZn//qMX96GyPlUbRjD18hRxUBKLtmKkI9S7+ltPzs8f4EW
xtS3pEYAOVtF+sP/QR5NsGP32Lf+3zcXXBEJrEsn26uW5RrjCaUN5YAOV9FfByKvVO6dm9ouqELU
4WWHAbJhKxXx+HvMv+E7YiV8CqGdBHhdQu8/vmuwcGr1yQ+IgYMlcRPR/2KWXvRlPJruS4xGvnqS
LO+4KwnRUcnErw1Gpyw7Xz+R/WV8VWrh7hauxdWdxhWYZ78HV7V+bizXjL5ekD6r/VffK9c2D/Sk
s1jPW6sMv9k03H5lWAluqYYd5YGiR5ZP9HThhD2t2bbH+hB8ur9W6hPju5CJ3OOzqGE+SuJogB/0
YkqDHrQZe0QGeaj8RBbRbSP7k1heH7aeJUBUSoC8tmz1xJy9rycjtorLkAxN4OrhRez+GMSm0RIG
xQ9rp8m3Ld+0FLiKPp2fB3INqlXr123o4itba343MQZQuTge9mDhHBvmFh0QoIrmK+N7YgcIKNHN
8Lhqbzjk92DCUGcuCICZMBs4GeG6A5s7LJ10hLqYviDaboidkjNxfOW3KZmtR+zr0+nr0sXcG+ka
Nd8LL6drbQ4y8O23Lrhr6EcGwNz0VXLWP2PPFeXGch5vU5dduw5s7fIjLPakkqEnfSBi1AwFdpvb
+zgH9oEQ9mYagEZ/kQJ3ebhWfq7K1D2qNAW77TGBQzhu9qwwnJQScgcmHrMPaiL0yzdSFYhD0YRQ
chpiA9MXn7ZU3G+8T++1fkkfLUXf6OhUYdNJ+oHKM0KCDcTFjDr6wBsrSgCptLRsHBIumumhrOmw
jdfGRmoF5PvX3IJEoZPM6gNw9JzWv+YH/m2w3T+Nv2M2lGyhVZwdGqYX6s2Qx3+HuSio+dmX8MC7
Fm4JwhgTu5q7vN9wRlI+ADDQHbJQtTM0Chw/lM8IOi4YLAtL/Ys3CNhJ4QFZq0DA0ND/wwpsl+Ts
RHlhLoqixmpZvURiJM+T2B0vmdGAao2VJBtL+fX6nNMC6qIvwEEHav/l5GgLVD6wm+ecYeGiWAZv
NSjZGw8s2eafXJyZhMFBYWFlUx6HdLoepxZAret3NFv0yVKyfmyRDpN+lp0fpeSzgs7YAsHdIcUu
jnHXJNnlMysokJ1nfzxTB8GbneLDDG7umpIfxkCaqZydeEj48/4zDlVC1biTwj54HlhVILqvOABn
NhuUaN4gaBQAIxiNMyDIW6/3MG/4LkV2UA53lkmumxI0Ra61k5PPMYoTyZyyZQAE8bbuVEqQrJBH
w4C4WUW9MY2Q/G5Dlka2nNkvMzf6PUtV9/W5qYvVJxdXeg6Wz85CAbLtIrxwRi1FHT4f/DjFiVJ9
xwXSy/m2aXSJ8kQgvweFSW/2wWEMCyj+M7Xu/7rZoudh022Ehqw5+JE/c3ZTiGp3M0g8XnXZzanb
fd9DkY9IfeeHZLUddOWxVbo/I8L/pvyU3H8E1dQDBqIvNv9A9IQD1ZhXs8xIDNzfI1RjnvuLWcfr
75twPvxBRQq97brzGL0nvY4O8SSeERwCV2tC8E9cGATwaw6YdEq5Wce+sPLBUhuBb3wIjP47D77m
4WZV98QRcTALswLxEMgLR1bs58+hzHQRv/nLaXpRhz4lDsd3fNrCC/ME4Kj0+PzuJuDvRu7xbjvj
CHwJ3Ldtz8NWbiLOhF0kTeAKrndcDV/i96HuciDlDaURD/L4Qc2jxa85/JvGfFvbDFquttNgxadC
rN228RrnTS+IjRlKdf4SOYccdjVWsHFWrCE3u5Cxu6mRxYOdZvkfwDttJmXRZOsArGg0MrZJRhPI
HI3+g4f8AxR9NmXiq352oVvy0ELOSJsX6bIuGk2ZymljcnFfeRUIIlOOD8UTJTTHfMZ1wPKsUIco
n60qEue0PeJZKseZ3yYCyv4QtmjKRQMd3hJbENvsrlB/6iG9OGoL9tsC01ZwGqkBuhkqHyPzNdwI
VW/cjo8/PPmd2S+ayH4R7JZcisyWq2YvyFhp7s8jglYXtVVnoDLPFprdr8E0/UbEBH+6D0DUJN8p
f6Uy7Gk9eHN31Pd6czg3fn9tKJMuh/6Ml7T1kJHPuRlz6cV4qhwNfnstvM+0Z0sDzHNyORNxR+KP
Gb+FNs/uW2xPrsudMCQ5RHNpGBu8HE+JCr3jeCOm33Rt1ST93A1hAW6Fp1JHoJv4gPW0uqe9q2+K
D+6AxnkrAsxafp8XRjqzA4l00IY4j2U3eB+4RwdOtN+72HdrC3bU+ucKsqm60Nnbe+kZIgpnMOLf
2TrpXRWgQKLWyT28Is6tFuTkZkFCgW19l2n7bG93QbovVoQngUFGYbM8yIFuki/SUXqlTulKQ3b2
FfvM25qJ3kP+bvxgE4MDjzJtAVmyYYuSAASdBRP+bdvWONbaay2XFgXc9HSvqicP7fJh8jKgY3OB
2TeS0ecTZcFrDAz1v/iLF/KfG5KjMYe0b/Uj2MSn35O8uggimzwA9sVxMydpGz0/yHwEm//hzW8W
dpsHH3IpKviAEI5ariab6lhz3FnzlgfT/Y4siI3zflKkXicMKokGP1IIpzFNtjHllIYAvuQ5PW+B
RV/Hs3dtrPOXZj2zRhZwz8NT+Gz7CwfpKznVGvGp8EIur9f4m/xr1IyyT8YnK5DVG+dP50zPQmt5
COpceATpVNTvpgZegW1PgnJYhabofXvq11ZjkMDu9VA6rNu9/IJ355iXQ0ow5UujpvRccUS9aYlr
ufItk4xfUcxpv2H+uUBMyZrQVfrrMcYGlXvErNBKUQegk3qQFTG4Z9bbmvSEGGdQaZbrmUvMca4z
4qYSTZmJhfAuK2n+VpRI06KVXL3rFFE/7bm9fWWio9yg/NtKaMi+U/ea/QN9VXlM+jiwCOOqQA9U
JRSjeDgngYMBjr2ITJ0/bbxC9PrulQKmTWJfWPM32BicCWx8hu7tecCCk7zF0CZAZ8Jrymfjq2n5
ibOnna0190ceyURz40w4oUYJJ9P42hXZZLSH9/M1KVMGKAMEW0eBQGLvo0NI2K+Sx4TpZQCBqENa
wF3jC1K8aSNh1X7csUbCt2GxbGT1PJzfVlSSHgRmQ/Ab1acJGgE2szOkTB8+ueCkjuRZAZr+7yPG
B5F1bniJ8TnPmAL0qm0gJhXp9jFsYUnHDx/A8QnZM2TykLAbDXk+gMCck3w1Tob929tYILCkRvJP
b9pKFps3YkHLisEW3BJ2/zyovCZHGg0buff3ddqJcBXHpdIWgO8s0CmwfFc2hdq4Ur/aCSat7J6S
T1cx28efMKwnFlBK35WZFM0u2puKMABIh+hVGHHip8R6C5QJpzujF6gYCwolv7zvfw2Bw6CAnETZ
Hu+xAGugAHMk0eu8o+bgwUGPevb+V7Zjkx+0ePy28RBiyI8CxxqodCWGMe3UIKXZT8qAvA4HuiID
XlOCDY7kzSrRt3m9RrzygVGdGHAhofN9/K78HdqRN6O5RVp2TzKURX0CdK0nuVzcHcfl11Bi+y0g
HiyqicvCWQ5KIxRnOdvu35HNNGljU4m7Nu1/FLJ2wvM7aMcMHPtZtpyDngUXJTdOMQtLy9MqHC+o
olIyQ7ehzXQt8CrfZ2U3CshG0uluRZtHJyH4uSTdwi1A+ALzpt5pJQP+z+BMzxDf+59LyS6/I7Ej
AD8Ru0+lnYm3w4fs4TFIzzkk2ffHgqX3uwwS5yrg4RSW+tTC8hXngEerD3EHZ/xF2V8W283vYeVk
038ySzPklC6Alq8SeW7A5GwiMAfch5P65pwnlftrkITsB5G9eaS91xX5xpHIceirR0HlvDLYzfop
4Rta6hzrCs3jYpg1T4zloaMsP0TDJ3AX5aR5uJuBr7LR43vQN7qdPXwzBS2QSyIDFwXLw8grxeIT
Gtp483EsXuqwD3OaAK1KDE+gdfE6KgDIAQG0m8Omw7svPyI3g1XrLtVdnzMxF5t30xhr0c4L3xkr
T1ejwSVSTc+S85w4iWLTL43M5zgmCxLmjtVgXNZWo3ivQ37yaS9fWIn1noD3qpekREoC7ajf8it2
fSKZIRDoPNxlVh+e3TLxKXJbPUeIX5p8jHrk4VQrx77mUWX7VbiKRqBp2MHtRI8cyP6s1daGrOeh
J1X4QiVrEOPAABPwLoVe/oI3cfUy5CwjuZw1BZCXUZhVLNoUiTc98awpJzYVCxJ6i9k2iqdO8pLW
zWbYrKhKmzJPoGHvR+KEUpy5T7rUILpf9ijIl9Im53dFpfEa2fqJH1v8Z8dFGK6IkkJhZ/uDXIjs
ydxwmoLqRdqdW82cbC4tDLsvjOBQOzsD9NDHVSg/AlPE4EbZO8b3NbKufFovMSNDnJ6C+OJXTytc
rGQfpRXEoEZLdn9aUfrtznGlolAKFbrzhtAqhrJQSw95bkyhk0qelbDC5eQ89fgEYuOJQpbiHaGg
ijaHZ1vcKsff897+i0LlT9PYPN5n5fwV7rd9KOP4QNjZax45aY/SoDGOCfOSTIXEep7XKciB/3Si
hmPdQukGto5uci+Jscg+wqhzBCud+f8JSkTzykrdsD1jhl7ggq1RgcfoUfptkIFHcvYYUu/VWkqA
42B81nLRpw02ZixtRzOvPcH5RbIFO94a5oYwPE6pgv21mXq0zveB6/wYPEViumZZLJHy0uQGeczC
G5J4jXCWmyOBhie8Kp7oZ7q89bfXUusD8LyWUx/NBSiFUfACS35FObdcXcUEgkFrb0sLEhekFrXp
p7ybQEtsTYqN/sgeKLE7ItknArGN9Uf3jJ1h0JJ2t7/YD41823QBYeCSZ4MKchOrZGb6W7aQDJok
rdPtANDABxqa0UyLg4CNk5jPGM7j9TNVqcuf7QqC180NEDM1nWVS3euKAG1wlOSDTPGMrmPhzqjU
D8j7zA3LM5D4wShqX0iKVehRam/7NbIaiSEx5fzJca86e4YZZtr+/dHS8hP1Boo2GicD7bkmW/zp
pw+Zn8sAG1atQHem1wQCPTpFtAbLr6Rnrn4ShbeLOFpPY/EyDnXvFEyum2Z66cF/Qe0vBYZlQuWD
89r4OfE0gRch459bV2Ts0h8r221wWLZCJyqTFuBiIncbk6DL6tbYDP6CRnmFQrNYzkuXPYNqmcZ8
75P9dOy2f+8f5WUTVbQ23fE41uVOZOg1w1n8Pmd5K+aQc3cXH03cB9Ix+svGPnwt1mkFB0NAvNjC
ffDIwS9Ch2bvSflJ/hhnrYsyIBtUmlMLIrD4sIdbL9YT8WIv+STgQzpCpOBN33PbYeBP6UNVVfne
nFcnR+pArVbFm+FyMR2tj7xiLYYVzZRvpUMuaTB4MSw+t92f43/trlbufQ5j1PA4jP9RUrSOb9jR
eEr0whzL6iCMl64aelP2B6W7sTfjpUGsG1I6jA7Ko8fb14WSBYPIk6be6S0f+mDkjg/JVWAMDwSk
ziNbzDT7NDJx6ML+or7nIG3MpN3fSL06ekAPdZJ6r/MrhPxQykVvhxyUW6CcpSXSvxM8eCq2uuec
pzPAzFEUg4TKsxuI6xw1CNC6bbQysTeCHTAkPPnRiZ19NFh1TGh9uqq3VObeC6Y5Waaoj9v1TVoX
BSs6O+vBCwqjJHNO+6vHOtCY9MpJhpNpQB6bdIYyeHIzzvMs3Ho3nPwAYNPHcveyXctbrjjBqm+t
Dz5uqc+e7Xr5n6zN7MGcvHc6GC3ojKw8khdB6h+55fBUeFM0jlCGu4x39IYedut8aXVKKW65kD3I
nYbd6pAQSDhDnDh4tUso5NfSLifjyEmZhd3CQ7OSehsRvQ8s8QTRUXQ/wkmFYqVMOFMtsqXL5OMi
iX36RHs3HHK9+WLQuDhiWKxNeDjVqiIydxD1TwWmcRy46etk7R8corZa7epo+BKcOzS7dnGRlFH1
6LiwekfcdXh5+EhkEfL9CrCv2yQivTuZgzaEoBuvSg7Sc3zKT8rnVe5rzNVlUe4rktz3Gtmdk8zs
j7gmeiSdZT1EnKvUFdT+LUHzhb+IJAQ1x6D8ACZ1vbR/W97rv6wRavk5D0N7YnbhOgZmXQvQahm/
tJzStLuV00BGgDEhdDFDvRP/bkg4a/PcxowoNpwE0Nsc35Xchm3aHBx2WHdSIFPRTaKSfAYZYrbo
gIH0AoD53x2OK3U//HAfQ+5oyCZ0yE/0kLEcthssExw+KwZzPibM3laO3xMGLENjKKBl/13UrgAK
HqEdnjP/ArhkonV3pmUaHXGLPtf9FlyLghS2NquwBAT2xumPB8HWf93/zbRob6WJW38wT8npi2mx
gHtJG//R+Hy03d+0TAKYitUyQHPwsvpUuLi5r2c995qTCiv6rmlUb+WQ8SiWNiIuQamxbSPaJzzw
8A4gzu/pkKP8QWA0I5GkSophXqyvjtUnXcpoR8/4l/bu18+2se4MBcPwAgzNPimpc8hy8YcfFH86
UkLs6foDBfwecu+7SvpsQDgPCDC2V22SB7zuxz6bZYeP6PkY1TM1diAo8i3gQTif7YOyBzqIOuC5
TZOQgsbTYGnrIm7L8juyn0hKIWIUlRGb2zEdxwmzdC+ldclSWmAyDDuXgutaZdz9EC9Z0iNXyiJE
HV5cKey/+T57cyaKdj8mHCtDqmiuGobMfjc65rfKAkjmKUUiZKdSGDnDaCv+InhNovRMSv0vkQmR
esYvDPCBlNaR1zqptCKwwI0QMMtwaDpjhiUmwbactXRpDEPo9xqaTftmEO8hbkzQpaNCBiyP19+I
sStX3MJWYYyPrA0kDnc/P2Zo6QefmD73xFLdrok5hUPghMT+BiLZQW+b3ZrWqupJ0eLaaa7ZriWU
cAj0Oh3epp3U5rtjiFI2sXGTsdlPwT3zS1Sr1GVHiX96VMJO5yPyuP0iNq9E+pALrwAPywqRA4Rz
sQfGCr1IZz59G86StsoDVtgnKYISdxETb0uWdClm0JXTen1iX6H7ibP65K8IaoZFB9yH1QK5qAmw
zcQwnLy11uqu7vSClB5f+/4B1vHle6NT2+chvhOWQ1IFVK4jpojGgwiMgCfxMesO5DaQip/15PFr
e3B/Gu0kvOalFJOUgkvMrQdiH8ge4uLq1yR4lQcoCgWTHcApiUc2rxIUan5kRx91tkV5nDymHp65
aWnXeuST27zeUA4U5owIfGWMzkN6oP/0vUt+Vcmlfvox/PGumo4lLuoR50/Gm8e8bnUMcf1xycDb
G4X8DTID9dWKFwU35BPh1PGjXIPOPRLYiKPOxs7FhBjG0kqFsco7xjq5WM4qIr9PVRxlm/EmCZ3L
x8Q9nuktA/damlQlh9zIu+bPa9k2BJmKApQzyoFsUKD9B+d7ZkQkzN4J9ZD5QHtsAqpf4M2j1OxO
ygc1S0ZGsxE2Gb4OORpn9TXb72sfbzbFz7PiMvUJs8xAtB8ho7hgecfJ8KhAG867Lz8v6IOSK2M7
BRJg9AhMsl5G+4uPS0WMYajb00hwMrEdKaOPFDtoYQ6rYNHu+t71sSAtswdI1drRkQp2Z3zy5oOn
S8sElQtAISjTjkCq9eaOqAtek//qMC5ktpJ0CwhYnt0E7gg/NbGA7ApQdjxcuYQ3jTmyCiywTaaZ
yByUEmiGZz6wEVAteFLWqrRRlKpJyUI+vtYgLJHuOQmQYXDoPoMguDAg8bDZFRHh5xfmDf9QnH+a
F2MlwIEBXGqMeYDyYG+rsAKPX7E7/fq8Ku+T/MkekCF2bU03Bt5lDNwB0upUy9c6s3qhNJwdnEwY
jMWkkX+b4FdMqUBslxp0WXpueENxtQPUJLcT+Iv55NXAiBhDYaNNv11UsfXEkdot+DBOl298uTPY
ukoMRgywEJUutHnhr3G7HyZXYJNZyh/rFP83NrJ9hMVH1yF7hpWJnPYlsedKPpO+OU8zx9SgouFA
jrvl+EBnXYxpMXyfXzjPfD8RKuxLjdFk/pYXARJ34Tj07Muf9qppuVfCn5tF3PcTqXbXxu8NYdzq
N4YEfa/b57gAOoK6/1aj1ejf6kFbeBg4Ih2K8tQfGU2tsw6SAuqjy7grASvPSVeHFFsUu+RMyJuh
WmkjkfqHqERF+VyqE27+0XdfuWKhMMGCUJeqvtkKRXHPmAoaHPHWD5vIqhnFlQ2QaCz3tWy2GHtG
3+1YsaWhUD5Otv+yO59imGYa9LtcTY2G6YuWlMN7wY0T5qwmzg4M+ITQ5lnK7i4trj6gOIngfllV
HzBW41VNUWV+W4DnzWr4sb2RzMtxBh3mlKzP711KKjs0s8C4YhSQkkGQwI/j6oORSBNszieynDkg
/+EhX/x9tAsp/vYSW2eX249CAmbrg6oNiiQUaHv2QYa+jjHpgnQH6jeQ4VOpX1gLTrriwFTf2st0
a6f5f6jjrRiAX/386rrKw+eVlABLFuCsdGp1zdrsVFaktlLz5d2ODhewTG/y5C9boQUZPBD2Fa4c
ikHWX7UpOMxQuyheAqv866D1dzyXn5PEPCbQsaliSwwMCov0YHSg7Ka/J1qAZeRKnQNN6FCMaCe8
X8+VpwjGBnpYsHmTTNDG68N/ovtGw4kBUpzSq90qqQoPXEhILe5q2ofLuYWT/Gl6QY+/F/nNfDMV
RGZ7pjvroyFpYxl6ymmr7N7mI2CAgWHM1AXCfl2b3HteMgr+e5pMAk6BXblHrKBmwmYDTwikULSN
5Aft4TYWhsecTcxhvDDV9owWvycyewE7ivoE9yGPowAOHG8gltEhGTRsTXnXdhLe7HYBhcp/OUkY
LfHAC5aCsehU/HIICs62Lc7VQZE+FSmeZ4dOWbyZoDStyWQJ22Bv31Q1LvHFebJVs8IL1BZ+o6W/
x5Gibmq5Q/uLmj3mwaDQ/O+jpnnw9dU9ybzlWXbuxeDop2IhTXCHwn/SJLSrj4pbkBWa8Dz85vK8
/HtfLiI9JzZLfYD7j2YB8hf8NCWgromTqQIroWBTDBm35N5+LBjxgcZGNRGKxxrl3vw/OaiUEv85
dG3335/Vmo8tPQJuy/cbrOoI4jni1PBRnbvjSooCWWI6+6GYixAeDzE2hJ6c09RCSg8GUS72YZJI
dFfoGnaNHG2kUAzIasskjnYiCsu6XWYmjMlpJ+QYowW3m5BDfZYc8ytbDJ5kcnDfn7JCMShwB7P/
4XBebWGgOwFW8J08ihH/n1CWw2H0rrL5QK+AoQLH2grNeu5hxfs7zKD20uhUSapifS+iGk8DH+w0
FEZlSLQBDkCep3QKlyZGivWXxUTUZnjoH/cMsJX0ou87/nBHFe6rz8Ufn34MyVPq//9RuXG+Pagb
Hdl/TgJ7FTsALzQYLJAipjUpRYT3/toWkPLZyUYb5aOvV+ZQHDJV2Q/wXLhKS7pN74BiH9jyYVQs
AMDI+kpaKeryHRfRiAvilTAHFElg7eX7R1JfhGs7rQczDfY7USqE//otP46Lg/WiRwMUKFNn7G/8
c6bzbkNHUP04Eyx90C+z86Drm7NcsMEI8OWghhNStkVDdWoSe4iu+fU4ERbG0+2MYN1BC0jn5Rjd
P3uiry/RihrChzO2cXd6haNs3ijgbr2IGEb3d+syhHi3Vi39ozBG6RpswstL1J3QkJt5u/jGmwnT
pB4Y7x3Gkh9xATV3gIXnhJzkgH6svhu1GQ7I/kBKi0mwSq/iPTAsJ1RilBm3G2ECD8kbKHxDZWhs
kVcOKIEJlhL94iy7brvY/IwwgVtPv/Rj1+Qptrud1aXZLH/Ioz6eSM1SpGQHHpGz8lckYd3mb8Lr
Oj65urlLkU45Wx/EnOtES6bDONwipDjCs7+AYdU5OY/iRC17dHH8K93dP8NArMQSKJ/9tdZFGbRa
x7ZZUZ3ODTyHEgSKsYASGHmknOCUcSf0EhVIcXzx5OADBgr4tfHeIEu6C6Z5HXnWZnNPe+wLge2y
uMds+YqUSY93SL86MtA+p7GPSONSwqYjn5p6KC1tyr6mHNyAQu1hX4fx5LaZEE8kD7fBFDbkjLJj
xRyC5VcdbtpMFq5MgIAc9XMPQfBtZJV4CmZ6nYmpt0Xct7awSmdQ0gdd9zt29OMcN1wT5UjKh8ck
ZMhVtOrERkcb2cgKdxzivYlZYNGTJSwhfmgzC+EE88bLuu6xBC5eyOCBoZm0QmPaGM7reMMt03ND
Z1L3fgP/y4uh11GugZiEIYmFDg2f2ECg4YLQv9zHCl2fpl7no7jewVUHqp8oMXBxurWrwUJB3DI6
44X9/nrAJy4DWArCFcpLnVYhAYQpwH2k/kqFI6Kde4GnIE6rRx1KK2jVpdGQ+HrR1GPjSd6bMTEf
h1yXD8H/cK4CAnfU8WiD3dzI0CEWOxJtcq600Eq1bse37R5pqwwVR6PEhxT7zt2ogRKUAIuK4+nL
+yPFoLznTGHGDfVyRbcTQTxYEwtOF8LIoA9hZiZJ+dRt23Tb5uW6K5r/E+g71YOpuggyavc74Ru8
dYMxLFmXXXvybd5YZAbqX1PfSqea5LKZjcGAa6SagvmiQUcxFbvutK9zGE+UARKWXP4MuTzbgJbo
OmxGKmxFdRI0qanFwLvvZtBPX2cRPzUb3QH4SI9l4VexqyVYE9jVwUDs6327BOIZU/4HWjY2Cbye
OPefoTxvX+Fg9gS/D7s8J+VxnT/ccPwtjqFPIDGJi3bh/ubYs9DmGZzsBpGCBbb6iK7rEBe3nUDi
a3meLKCHQGQU87xLkLR+FvpV4WaBdBgReF0n8D3brEJxYWpxYLQl8AO0TMgWjUvm5o/mdRjuDWfr
Rp08jD2pWgwdgGbQwnAgbQYJVOHbRpTMSvhpn+Bccsp74lteiWnSkxFfmK59rkK/DXvQ+t72vgfh
v4dbOIyNdd9Lm0wUrooPt9Q6yz3KG9UKFMEujFvqKmsDqo/aUvMfnGJqGjfLb0XGb9L1BdzSHLAn
4cQLdighfrtvWaw56xSxudqNdNracpH0/gbFYuBDaiSgVQ+pjfowI43NfR/AJwfiMrrZQ6njygkD
LYAm/hNe27GISQbD/n5zlJHQXR9bzwno0E7luBqKucCxhk8On4Fo65GtoRwTZAQeJoga1rT/9EBc
j1Q0JQxF2BFrdq6G5+5pDVL4uw6ltIyjKdFmpH9Qk4sQ49jbQgVQdzNLwmNwgXZX5jmr2NLJnHFu
yZRDmEiqg+n7F8jb1WatV5Rzn3bn1wjlcahw/VZuJFiD3Q2NCflaq067GvC8mjIoWtT/pLsx0Fe/
UW7TQqrG5xWEPaqPp6wBFCml2A84yvO8g88Ct3A4RxKjHUYS/LPgPi2xyHMzSar3dTcGmOMp6G6J
qv7mmxn1Rdz3HjqtiVz/r3LRcOOpJ5TRADwqpY8uR+ihGf6gaL6XAWUuCh+AxPp3Zy2eImnN6xCz
PlfQDO9sYNmGK6I/14gx3k0Ym0XgU9EEiKNfcG+Qa9eHCHYUQPFlk8Cg6EkvqV/n1KR826JaS9tY
/oPnEjMxYebpvdMZHQPsKDh0lIdsUe3gfxNFaeQ5vCmMnB/ziLoVrNptqsVgTcHTni2udqWGsl1O
CqqxVmfhliPVnldvcFFzP+ZfsQaWcA3FKPQjC3L5U6QJ7WbSOjPdLhvYd9Ft/PykqrAy9Mxy67VV
ZPzEUN8PeZFnoBCTSroP2X4AEKb+k/RKSeEDDGw36dtdvCd/nLG7c7pZkKjCkPvVpyrQ2xmPcHek
1cTdbFwIXGhMYLL+RUi8tyOKDnYA6CiuayNyJiRg2HChK8lbPA3l8W5GYMJ5I6yLRI1cGkOtDOhC
T+abkOoOwhdmMrM5qmchzFt5m+BPrs68BZr/tIexk0Y9BdJ+2m8U/NG4ism67PT789hw9yciMQw6
2V3NvUlPx2PI/ImozD7Ng3uWT+3QlZ7OvncRmK1TFdU1O8BHxQXTLFJOYF2RFsX3LiUO1x9FB4JH
J+p6tb2R7f8MiYbZlxMu9Zi6F/M7Vm7GfWwTOVIujHWp1+axcYsEVyPzk3OgfB5TG6CPwPKsdu4O
XI5PB2+0TRRzpTci9IhfbZeimvbfK/b5uVjPbdCqp9J3BjlEcln1PQ8MpSaNahUkK1npab9WHhll
CSnefGEvPNStEFY8vJ/Eu6lN+MMQbBtduxlbmnmpU6mp1S3tCnQ0kYtjD/XvL1dUxxqr64iSTQT9
mquSIhJXhNNWoVKWA/KugUjW4NB3LZzEmxnlgWHuPc6cLDKLmn6CM8CqYmHnUVP/WhOuDDba5hUO
bC6BntxsrfQF/fv6UIyoyW0wBeieMn5DoiGh2nqDSOS2Y5Q1nqfkaXuLp+A6DOmiUxAdSGclZOiD
lrG3Rnb+5dEOR0eRxBWWC6UN9zzcgEDEX7TWRBd1F6wYN7Vr1Xf4J6bir1vo2dGPohmt3FjhStuS
DoBocNjm0KkwlphCRd7sEIMW2u7evvyW5Xe420yDjhSkD3oCHYEdekbiRT88NRhRqYpsI/qEbnHe
1XPfElYmMlis+JQQzZlcU6RRf5JWli04Hp3KYuYxm7QscJeYzYyb7eb3miZ3MemklA+V7v73py3g
M7qkulScicQP9zhvvVoraR5Thc3yF9HZi8MwcBWtcW4Vn1NW6CntUD5Xf3gNt3CuntuIizjEhvL2
T8VOiDh6IsvYSrPa75ME+Vb2jWNvk5CD5DYGcI7QkX61gzhUrhUhACXG2//SIn2w/aH+Zz0fjdyf
2mhm0VXUsHvVeGi8xINZ7POPweNLop5gwno9SMIO68SNvVjuIxvkCN+W2s3S+OCSEItuWeiozrAu
LzVR8ZuQ7PlBTVHbnSUHjCoUrCKLgoAUe2fesEeHI8RK+pswyaurj9PZCVzzZvcI8/7kj0gJ9oLE
Cf+tXK1b5Fn3g3JZ8l0qNZO5f2Vt/etlvoGMiZZeEix/7rv6m9aUap3h/llAEOzjCyan5ZUqPftv
YerRwxSjx7WS/wPFiJHZE+cJgksD7aXTONymp2p/zYCwx2NOJjek5+M8Y1Wfte4HA+6U3BHs10wy
PIcteYEQyYh76mcUlsaWRdLt1+gIlZqB7iVJNukFlQNaIvXiDsPvJL9dRIMTBmLIi7EA4rgymrel
3y5k3lgxpvNVf5UkLAvM5QaMJpjbS8ex2g9zjFq3yVTqXw8pBfo8haA6bM/ztOqwERvlofSBt5VW
C5hJDigJLSK6bZq5Mn81mRcJFsqnHHq6eACtWrZQ/CTlH7BnpDA6FFSQQyTsowpzmyWZEpuxyC/K
H95GpBRhfdJh8dq53nSgrPzBDelyYDSlEBhL0feDTfcLqumX8qmZGAwvDWKFer3bkqujnkJiVzcq
geqjj0FEnmcbJ6dxz3VVglJqKVpTxeYSYscFN+e8zbk9HFzNycFOEswAoEGqX3fPEo4ywcE5QDAi
3LoKVBy1BUKTLd2MSAe5VTLuI4tkigu5gDCpFEn/fiXsJpugDEKuz4Yz3reSVrNUClfWNiWcoogZ
Hxbdn8gWn5DCHcivyrxWmqZvKOmU5/AJDOhhPeGRzHIBttkWTEhvZPJHPY9aEdZ85N6zAh634OuV
kQ4YoX4kNMhPpj7QO4AdFbLapkkWCV4xZ7jQ2defPKhGvxFvYnj/F87S1USNod+DTJ/+V1JDA6sX
FYuGeibtyApk4ZKo6SagHFydIvRowf2sR8ujQBB3ZgFCmC20PeWoD02CPGq6Qn7rAEnDZ5hSAuSp
MlsrpYQEcSAeNq/Q74LgKCzeki7nP+Kz/KS9Vo0uoSZpSVSah/yaPQI/FASTwbBSYhNng3HJ+8A0
Ud2NyV//xlRB81/R4x/vBtL57mtodbDtpRFUBMAeGrPy7hGxdF6HjNBB2FGlvpY2QdnFUzbEPNA/
doDT8VhzNIyW98nHwEeNaqpN9v5c7x0iiFa2+pSTgyFqbAoE+AnG2a5DfyVrAVR6wblE6YwFIA6r
ExNG/kjeJuBO5hanDwtP41kW15G/aOdK6PeTt+RRPugVnY6MCAX4LGFci7C7M+mmx0Koj4meEWoz
CbOzYyPj/1ylVVCC0JYToD2loDkLQcMjcrvplWkP04E8Afn7lWo3NmieeaM9//Bj0tR6xKh9edEQ
+EAsrfZq8Fc3cvLSEzOFbfyuCkKMXji8bHJRPuIM6GS3w+RnCD0W3aHjrPSQ6zGcGSS4WJHilZFn
J/FRCMD2p2m/dmGws1THgyQLNb0A+LB/43+brZdj2uXoPPxY7kD97qLTDcNsPsk2hfZ44noQ9TPT
VBVtaXKU81O3JbxHzPtKymBBL5HQbeRfIpSnjEHm3aPdhi2Wp4fQfcW2BpTebdYipaxneq1bsiSy
EXQaJrA8L6YMCmvysQgxbTLEJ0uZ7NVbTe31UwzCimER3dTPy97j3VXdZLJYjZcIItoIujI6Onf4
8vmj4Yxb0+TtOm1c/NtwF1D6gsOrRo6WR0bPtAhM0Toqyspj+xfCuzUoX/KEFU1bW1Rc5X04EiW9
m7HKfyzGqIZQLLyt63hDhdax58ep3e47DrHVZjXyJqAoI+qJ7rZyvYEr0grDnEdvYNnGFb6Wj63h
eRF3TN71C0Gxsh3D4fh52za4g7aKjPrB12MUi0dTp/7w8oFgfuevNZT5bKApLQe1JSv9821IV46Z
/8otcVZVQdRLpbo2bYaVQx9yFFkc3edPkSM4EtnQ4kIGd6S4ng02GGLxaWfIl7AuCEfUupM/HRtx
8zPq0bQyiNCL4KFrozUN9oL3XNsoIMv2iIoq06xet+uRz4UZ5hYJZieZAN49JMbSyBQHa0VoMHTG
DGcd+fTN9JopZVvXeg4iinUvRfph2k0KK88QtTo7Sv+cwgOLdwn6QdYaD1H3LVSPbxv59VWrRsFW
BUTm+wkqvvNoWSgQAjTFh6xLhUp4cqDB2PddgxwemABBU2zYscxD92EhHaCBRHT7XL+Q7R4WXFzt
/QWJ9lIwxHEyK3c9Su4T5JOXRA5mJH7I8nFPiPIpg7Zi4QoZzfmjwMa8KF4RQx3pz1pNZSchJcRR
IFxo31+ggNc+tGCUQp0DjEpg+C2dQRCpdPgYlfXPC0GxX1Kgp7O9zbgsKAQf/uU+NGA6GK0xaxqU
EVhj2HtB18NcZ2XoPZqGjrSzf6ojkijkphsryZpYxHCdWEd2qocbDnqGH/81MLRzhGPGxgfR7RBr
smSaDj1ZllxuKAnGW9ECiapmfCue0l/WITxnJsuM3N/OjlT8QEqvDwRRRkX52T+xvPnxdVrhwgBZ
8dOfGwwMcQmDMRH2Wc9ZKnIgaYC1YpFUH6Rxi+XGJzEFoS1yg7cimSoJoImtySQZyR3BWrM88oZA
iA7xV3hcIB8ClrZ+KUQMId6i0OewC6Llqe4HJ3g/u5Aa6CnHpv5htbHYY562tPyseiM+6IvRJtDv
YgI7wGORW3u+OvVzpiDjwlC7UybcTPuylzh9XQqEz1fF6oFKr2OAcbJtOevyyTyBz88/XSfD44N5
5csvSrNBaN/KFzOqtjEjCy/FRfSbutAdwzsNHIQRLmqr+8z64AU8sSzvf9+pj9ORt/r2BxiOIP9G
Er1dS4jP8+OssidJrKfRCjcGBjT2uoeVKkYbQoYFByOdgV4E9j6I097tfu1ayRJvjsucHzLxibvn
8iFDvh7PB8WEectCKUXw4XYp7cp9vEJvT/sdKN5Ym8pNZ9NRjplEOXSwcFtDs4xZ6PdF9ODgrDog
YDj5g4xi947iPjA7x162UXzPq9Xd5M01jbzQeHybYsNCpVYX+ksnGvczlJyautj047JK9x3+uv8z
r/kSzCNQfmMhxmRkVOdddWx9BBqcQTCefOToLpqdHehKYO2GR4K3gwpQhkAqj0ykjpr9bDI837HO
tTe8D7WuTe3sx7WX5oEH957aUgDZGblFS9Jq4i54r+kPj+39Cx7J9BTOUT4wK6RmCWvl3MDvZTWh
Paiyh8c8eTYmb8D4aQ+3nBbeqiXnW/Fk9QJDRjjdok9I50/FXuzNmRwMvn2v1OrUwBarkXo5CEvt
/OlLk1VjBHiFAd7fTjgtpVmP8SEQKYWgeqjkNXw2guqQOv/ZTlnZrFciwU4aMVDfgsapxLLqxGQD
FyH54nWoM4X9Pfqm5TtmLgd1BMCsxrDPNGlBVyuqaaz2D17vrEn8NiIcs3kbXq1E4jr1rXTEvtks
zjBoXzz2/tG+xWJm6dK5K2agPv6JPXWKLF9SGDrvZoWmu5y143+7sE3kUGVzkZx37YayHPDD0jKA
XhT4C3f8p9DQbMi0OPPKEA4yu03v9bIZIBZ9IYiOC4nbMvFLV7mbRwVFFllM5cCISdnjja3fBvz+
aYstJWDpJr/ofcwTgxoWhVl67E9HBnwisbHSVDuAjNzWO++qCtTytlfNCsimKmgMuJFiS1naVSKg
YCUHkPxbHRLwbbb3eoZnM0uWzssLMKsTFCepvtYBz9bk+M2WsnsPi5BeuD5GjfHV0aBfWuMKZtlh
f9HPzI2J861c2Hc/h5Jws3jEKMaeXPGXI0lgueKvSx0qmK5saM/KhwvSzwk9yKAMddTPjogDCShM
jspYDcDYLb2ph+cj5dCvCOL8vs1Kcu3mtbgEMOfKPSa9SaNgtzt7O3+0jotBoP1Z83qHk22r4Md1
OXrQ4tFcgZ3J2tLX+xVq5T3IQh7ybnhjqz63Eu8zENPw4fntpuSy4vojteQHluC8loGiVdcILbCY
tGo8tEWmov4zmOqR7Xl/BABJgLsUXwjHAY7j9oPDUWmgbj4+O8df25/W1xibtQRCmY4JGdeoQG5B
IoXfHaSSdkX0KNrvvf5XWAZ6zarRgvf+XA++LIRSMVqyA11O0mKfLr/lothrb315Le9vkPSbjS0f
WRLYyMJ3QYX0f9IyMO2yp9Ekr5YN+1rmdbS7fMQdKEHG9sx2LluA4jcb0qGKJltd5mG+Em5ptzAk
dnUBgajTzGq0aNN8J13Hv/H2955c+1xjeKW/TiVMDLw00NydjFVQAA3BoaiSc8RgrrwZqKU3Gb4+
M2Y6wyutDdMr/Z/nYoa5v87HTw6LeWXBKpRUxmUwAvqavvIvs0pXYZMX1mXj7xKWlDhRDoCiWQ0w
lW/Y52oPZAM0pa0LO/ha5RVrlFf3n8j8i1LTjnUa/L+D3GFJZWDEpXODo29Vn+hgVCPRA1U2nUSC
ZKhn3Uk/Rq7+jCiRbfR4YyEgDY+BM0YT+x0lCsEftM2uvgd8Mv88KDdZuc9PnnGoG9IGjEp+LvjS
w9BcQmXsmAEypIQx7yRigVRfj4d3dky1TWV4TcdZEuD2GHxvDatvE2+vnba+x3OWBvPZtrzsMWZl
7JtTARSatj8S/CKwmY4GyM+Tg8TQM7bXFzqde949hgQEtzE2VwVhFzQIRX8UTLwaC4XBIxHzWP3m
of6+XFH3/cqAGeZCMZnU2B3Re2Noii16k/4IFql/BblvARh8j3/nXgm65OY/Ot+dQ8pfleksT67g
6dHMUIp31vP9xZB7l6cwMpYRYs9T9w1wAS/y4wEjm4/5IR+0NF6ebFnNnwafnDyp0Hl1OY92vOOh
p3jZYmy4j6Mu7s/v/4jax1kE+JAAyhy1LjSrfM06h6sMHnUj2QxvoB9AeU1jjaJMQdjw/BFrExex
sWCprs6HFwd54kjFbtgV2zAdnN9oziLQPl2auf5514Yal2JmAAYz5TcLu6BGzITPGQLvhADgX5H7
1gHfD/jQdx6oFEF9SHkuoT+v1vNp1Rjn7wZ3DT8jVBqjgaC3HChpoEl+x/WfVpg+s+SotPT8/AdC
c4VulXlqCgow6h+BycwdJe9qbdVmD+4yC9xFUuLZZCvroJIryz6nLMJE1oY9DHW1cI8jIl5WLGCe
ljvkpH3y6hsr4C0S7O8M+R+WlqOIqu/srXD2+6FNAHpiLanELqfOMEbokS0CpbZpvT2L2LIPKAQt
ZqH8W3hgvKjqrZtXsNO/Jd49wXTPwZn+msMPRlnuLMid/0CarcYj5bViw0KCY6B7//IJCfTgjbMf
SrLKCuVUEJI1foOjdzKJ3lhic/8JfLV8O6FxecHBNU4q91zDEtGXbKCOi9FBw1L/iOlKJKQPLypp
BXsWiG4CuN0zl0V5THLg9WVay7oPSAZCUA4X8ezK5HGDoQ1QcfQmXL/Pi98n93wmep0eOBI4X6GL
hIGS2lH7dtolAazRfvc/xZ3uRfw3DVnct/yEBopzMl8EStnWOAvIhMQfdmof5gdFpZ3aUUaM/Tct
Fep0eKNs8essrlN1b3TGWw+vuT19SfETR0eA6v6s/VFf7BUlpFxLnbrYAMfJ2yI8WF7ZOvLHzDXF
5iR4sn6U+z+eUGe7Y70LKcCPO1o0utBK7JpL+uMmBc/jfzb3oDZMpkFnYJJCgpO2PTo7QD4gpwa1
oSmw+efuiMfix2rli5sG9PPR7jgGELZAQgyXNch0XjaN8xLXqqjKgFnMrv+AeLs4QSRrxYDp5MeQ
JNrDOlXehCAA01C+DWBLMWR/RQz+VBip9lRzDZmujgx2KWs5CmIZA/Ttt123hDUFGNDvIRVniBYn
ekLQlnvgQ8cnUBF3YnFZ2Ci5YsRCTP53ohYqIVY9HcveJ6LfYQ6eXYgeErMGKTGopxmk3EKgcd5D
cpajHweG27nmM33RD5qqzZvO3QnORieFWCyKHzDvUcKtVC03Y3GJDYH91NaLh87FhuISQ19GrN7t
dhdVCEtZpVqVphpjN1/y9iQt0lffoeDu01ol5DMA2GFf3GNl532s2jWmxCl/m2w96tglAWbPI1EN
b6tVEnmXomSALqlu5yhyadhs43Zxo4xb4PSKK+BUOhAqUpEbOaxVVuc9h2Ki1RV94Ndysc/6wAcx
XH1FIZcWYZgWyBiZDG0PlzZShpyIr+8VNHWhgq2AvH8I2W7LtzQvZUSi4wPCvpnAxEvNORxGPxDd
bR1/Ewf9gJiTRu/O5ASii9Jhmm+RRyKYLLi/nv1PdA05xMTqya0CCiUZX69NUC7Kp813CKI1dF9O
Wzg6FzqWJOv9gduFOxhKUaELLh50IlHVNuWLJWwZnahWLn7Y0VExFJ4iB7SpKBGvCfxzGDnJikMm
sBV484Qk4XNiB8u2ocoBNYMweC81CGcazI5E5JijecSOdxfkNm+mHESkCX+4Y3rLR6L+r80IC40K
Dx28zNyBAh6A+y46oG6jOJBsUWBk4KF+7n/r0HN0IGGvcELWFv6OsPJL/7bJ4di2NK0i5b4f6vah
6Xps1XeGXGrYyFxvU1WgjgMHWWYPfFT2B8PREUTuCO7FBRcxqg6uSBgeI3x4aRqP3rWRE/977EMZ
jLBtM8Pjvt9qHr5zxCaAWUTXg5tE2GtzHI1TzGUSfW/ZpTvSOWlzn92k7tjN7zAK4swpdSQVB1zD
DPW6xRzEnCIwfs+2HDAAmzoVRtaiYrf058Wk44XkSHoraVK3wkPu3NJtLVcw/yWlcbMohuY0iLrh
4QYinDucnH0tZ44uGBB/fE4abDiLkwSAOqfEYeIra/6ZsYZuaN+ppt7586fr8toiRuNGa8xxrWC+
zL+HpGfPl8/IlciNG705qnIaW/FkuWtQgdjQMev81HgatpAyTb4bOPR+68LllA6HeY3IVXuTsGIQ
7Nj/j19dH9cOk64kTghh7y9EVRPALGnu0x0bUpHPsVW49IsOwcp3g/Y6QgDwcJ7CyO7LXOcOpzXf
reoVgw/8xUevcY/zs9RHqCP3BlxshMyIn2vcj96ojQp4ra8TE6t6wQz1QBinzejTVPmGmt3mhc8V
nN+de1xCOY1Jc51UbSJhQ2eSv8/lZxKLaPtAzDjvQ4Inn60BGc5Se7yEfgK3wxSdoOiwdpDBOqOT
aB5mdpDStahUWzVxc1xax2txo+JFaGDm5kL/ENs+9jqPX90+a/kHoe/5t0OJUzVuKXq4xdMGmmCu
S52x+d+fsjW8zqHYI42AN1g5lRItU5qHg2G6AOJ7w6iKlr0D41RAgArN9O+YG25UTs4SG88jIjuv
c4aJfa/TUqVja4A8Ki+bFTjNxy995QfRNJy8g8ecapeUPvny4Z5UyylTRkL//E1F1k3WyB7pXx70
i1D1q+VSv/zNyu29TXZJDqPtTg43Xwj2ePLzjxChRea0bu6WOtRe9/oc0Q8JTrWP5QHjycrHmDQ6
np2X+7Ps5o20niitDkHoo4HlpXZlPgpFsUNEG/glk6giXHIFBai1I27Opoz7nz1dLqwKvSQ+7CK5
f4e1xA9t208QOXh0rgS22otnPWMQ6ZlfbfgHOFyluV0UOHpq836y6dZv/peJ30qmOO0xxY2u3nzh
I0LkLnjYTIzbbSabmcKXals4EjWH4dLCTnclbrSEvhGDW7htgluVDj8xRYR8U2O8irXAly3dgHdN
kKL4XcADmJkUmobnC0fBbg1k8VEKgZL3neUzU+JX1bbcq2BWirEe+JoMLwBuPXyVbuHwdlD5SZw3
ardk7HheYtrB0A8oyO4Du8Hh9fNCf5LpIIqcf9Vc7fLzstV9BnFJzm9hLIpEG+hcymefzsvEH3xd
BIRaDWk8PjYMTv7p1dbf6BX1liDmv4TKXpGwDRsr1jQ5HAWGwOAErglUOpYO2R4tuZmxMSRo7hTr
m+lw5CsMrtei1R6xAfZvg4p3L5TxCD0qP6nTeQ6Ux/TA5D6RY5iggZ0qvzfSRrqMH51vTy+yPYhO
3RotT9jECdX80kN35NjyvGCvae1yQD1dJ7zLkAuEM9pasVLtB14+/WhCkgcsKkQ9QBXVGqgf37lx
rxHz994VNSYMKxlpjoMCej5vGSpzD1nSVRJBYUBtTt41mRROA36M49e0aLm9zlI5lbSA2afnQ9EC
A9KQJwyT5LixpBwfcuweiXDG01T7d9d8LzbLwQiOPcpGPf8QLDMbwfMsIGiCRyKwdi1MRjynXZoh
hOKqXcZ4KSOaiox5xX6BLKVF5xwIwaIYjKmW85eHDqhS0bpz5jfDt1+ye1VFug9qbE4IoOVAvj9L
MYRcYJFhXQzJDeIkOTShmqYgDhDK0jgZBAaT8dCIlP2Z5YPioSE3Lw+CzSTnurcitouZGm8Ql+j0
255LoLo5K+IOba6bdl/Lkn4ds2K6OKk8yBqSHvSuyQnA0jTnm8vXSDHsSx9hBgRRXcvXho88JDhu
88AvG+bB5zOVx24khPt3B3EUL6u+/Q9xUniLLzhU+2ZwRL08rzHgq88Sb/zEYJEAabDw9dK9uNsc
M2x6KttsUxVP3vQFg46ur0E4uuBfKEbOyhceZPULDq+guT3kKJKjcJW6dJje6DieSTKDCC25WqYk
Qv5jPUt0RsJ/YZjxhKjdj5CoGdAxLVF6+gTAycZlBstYW+JqeGOgJ0wyrgcU6r10hx2gpQzr8bnA
2QaoXiKS+uTeLpdcsXblYXkrF+RPMUh7hpF0/kvrzD4qZzomiJb0RodMAB4z0DkBhqfqmZ7/3sHc
uBTAk5HT1zv/cXjoQULmz7Hj4jS3B9IsLEeFJFFx4pQhwSaxV2fEzta1b4wG4VDgqhQ7rD0EHaRR
ePVk3au21wmZGSeFFQosqfyq5ppysCnlnVmZY4kKjx8mlvEjnttqEX7nIgkNaMDTKYTe6sJziIfb
7YqwVtj5lEBs+rVypJG0pm7ATjHc8Wmz0sfx0BAR/HRMVGKNYszG4ISBVk7Ng/poeSkEefnU8YjG
kOCDwN5rKzUYsnLBMRU0g253P11OtZbplML3uuvmsl0DmNnP/KiitP4JEQ5vlM8eLnLg4BX6gNhw
IYWp7ulDpmMVn8Dg2kSIsm+dU/nya3Um2ilginAE2Gf2gkWJ1wGzELv8iVf6ONUK/QEkmITOkpSc
LoD3dCtsOs9N49H3eoV3UpPQuIP0+L75Vg0vgscyidILV+IpW6ngIx+4q1pVRcoX7mfvQ78BYopO
1yW7qAg3PNEn19/ADRCs3UJ2ErhBvl2FkvwXvG8DsbmLrmAodwba9LL47PeB4B1NM0VMcpck6lbH
G/RGUV8b1Ja0T1DggVlYu94sHLKJAzZMCuTrUqr0IYCBQ2s1pjoU3Ik9/YcW/ugJXsnZvR9xJJNN
4MWCirzCrjcWJ63Qb9JeLQJ2VHYIGv6m2GRdVi8ZkO2dS0oTDbTLzTAusTVvDYSKr1Hda9wzKF/m
IYYqWWZkupeKZZdgkFjy7oG6sB4QN1VHJHLkpOV6dL2D82mC8QCL3EPnGcG33pPBbiqzNrZ5LELj
RHb5gmXMNHrHloRLWBz7Opfa4qbyIu38X4PTh47wW9PHpEHJCikRY3yo6vwUZ4OWl8e6JZsalkKq
E9GhXrcX2FeQw0nrLnke9fjVa7NWiG3VbhLzHFqPxYEPxHVPZ7ee9BQ5U/jl/I7mdiM50wJbTGb+
IvELLbXD9FWTqFuGScQ84CYbEbFijYydPvngvsKSef6EhqH3iKcNeSiVa0jzjBlmegmFpQOudcx4
IGrM6eBAY6m4WxJRZvMB/r3OOij81liWwunmxo4ELcMdHyyZYAF4xbyY3NuJtmNcn9hCTUdO+QRx
RWDn/EdAxIGRzolhLV748YSgFvCzeoqvJrQmCpSsWOjYeTqJfrT9YDY8zVmt6wvKTcyC4/wW2o7S
LvbfT+d2iCCltdyo2YDiz7cXywiDP9KR17WgFvuDQsYenp+NqfeyZ4kKH47f7jFm8LRH/KpKnKkx
D75tl8IvE+IJMFnTw4k9PwIvB1akKc7g6yEp9otnU4Ez70uPhvuXOPiZzrBVbUor8AU6YxhCQDPw
qxDU+EDznGrEh6eqR/CTj/ul5bcsOuvASV4T3Y5YicVFECnwnG1HM7g3A45iJ0hlaxuTZcZXmmir
9GWqgXICFniW0WU/Ie0kDUgN9QRG2O2rKkbG3HaiFmj4Ax3BTOKrvAENhG84wUcho5yKH2qOeJ+O
os8aq/HbpiW+aSA25nioYhJfZpEeD0H8jCu4n35JqSvrT30bUFiVwcB9eFPSQcL6dzMmt5Bsp4aJ
PZV5g/ph/o7C32xEbjx67nocM8hGl+HQ0ZYqMsgPoJ87oscDKqqDRHdVpfbcHjELi3q9Rb2aCc3o
+faFpxQN+x5LwbQOkRlNHZIp/YB9vntixoy+BVZZatCJplk7gKGPkbKS5FvYCnOp82YJxHOg3DOk
ycsohGvzyOzt/clpkebHnsP1jlu/bGJ0VlebDdNbcwSRLfL+pXRJQ+ITWHtdBZHb8q/3OtYoij7k
Ch0v2IOXKH7LYxwRlqFm0lHHCbm9h+I0M16Fx7nzZ7TpPhy4ITAL2dKRTkjlRa8ikihSizxgaEt3
/vtQk1G1+H9vdMVfvyV86aIxCzX6hfH4bTd8fvBcmvyPfiAuvLf8rZtJbYNt7UtDJYlFk3CJrtji
zVSS5wrR65LCH48g3zy3eFLI9f7/6AFbeF3IhYiIuJeT95NFYso/RoZIOCWEjt78G88UaXodW1AQ
MVBaNutjuXQYVPnNjZUbvUNR1wooZEbEavsllMN8qP6PYA5pI11JPXocEHmvwn1cnS3EzFr90jwf
4KUww8sCUqESFmJf1tqV9C12KBIMR3jsUSMQ4dE8rw9J3ecYZRN866DBD3KtSQFTCGFWV/WXKq4X
YV3LXnwEDBtJ6i/I9B5nJNw6Ie0/E2JxpRBKY6dvlF1ygudhpqJW7aS8VoCFvhIcUMgXGdG/O2N8
5MrVmWxRtmAgCkYcyT9nnAL+Szq31UBOXjjq2hr8Tl4F3lpdXrxQKnXzkPQQr9oRgUkB1ZjbLM/7
dn2R9UOmVNYqlxZBcfRULMPo3Sf32cHIMtAhIBG9W6GR8k3wnHZ1s84GgT9M5SwJon6uF5qLSbtO
NbfORCpbJN0B585gBAF1WZpFMfng8brKCFLsMmWt4OY3caYwFVVRqOx2DHxf9ofkrcQUVxoDtshu
LMLePBWm3mIGUDc//jOgWMgVG36l9dPHsqDF3UGAFZVeVGBZ6kgrYObiTS4Qt/s4RY+XOKD1y+Wj
5IZfGjfDbnN8aXtyRTl40FcS18k6bFMKh/9atcd+k3ItjkNapaZaFyG+A/44HW+VzOBFlUDVKQta
4fYJStRCfXEDYqMXJrliHGHsRdpA2KZInORW/weg0pZsoAgkdfABwlXIF9DwHt9mlf2JVLdEQMRA
Wm7d8gOw2v7jlJQUCga4pTxX1g0LCWhatDGYPrBjhAuxRtevD+d/JwmeoJkIQftLfMACRALzu3xU
ZT2KMONGdlFAXEdS/K+wqb1cGGdgByjLk9y8Yy5orRqF1/wbgfVou9F5Q5CmP7YiD6TisFv5Uo1N
ke1a24cAFdr3qMCsKyQlYGC+78rWvfL8iifd5eQj4ZrJJ6Q9rBinskBQ2RQ8MAmVwhlnNFZY/NwT
BQNtRRth41cMwy5t6GZ59b/97GAna1L+SS1HeFNtijPhR5R5gWo0GVOpgyBMKrcJiesQ48OIJdJw
2O0Gf4KoXzR44BjNtR5DG2bcrD67rQW2WhIOjDGno1mor0bEIOu3JOqrQzbHhBX3vvDn33eH0ukL
Z0gxOoUZZEQ1S0am3NaN6XttZ4u7YZUTGzcYy9JFXm/FBw7WGXG40qfsrg01nVsiuUfXlBTeLZ4U
cho1xVq8wlU1lWvcuNPQz3S/mwsku2R07mYKJXonKhsLdENVHlE88fCcbHA+zxE0zil+R3LVuHmI
/rXetw8u9OA1q+WT5C4iBoSckX08CyT5V7UTc1z0fkr0X5dCX8eHiRFZCVvuuWp/aPTpYk5ZnCoM
O6zl60RQOXXOqgqVEA2C/rzNvcpdrutO2vH57E47w65psdsMHUBJpHRLjQm7hbJBL0hqPTY07o1q
LYEymGvor0HcqXb7MFpGJxaJ1e3zyoHUvaF0lsPF2i2q4zCwKvtPqrvwoCMiOUBXK+vZMAOL21kN
1BV5mMDTZJUOw5hsAsRed9zFN1bKJ0/T5N66oiLGrIGK3eqGLPVtB+Cm9KODhVAa20tFmyWX3JsA
ceNBdknpcAKX5HPhjCq+D76ibmLqEFQAL4JWCnw8HPnVGEIr/iAWRqk9JAvbQBdhkeaeQwL7J6F1
lVPPZ13zdP3FSCMklGNok+9tC/TKyL+HFcMo9bjUpZOWFlfVU4cU5SijtYI+7Myyw0qokVyWyJ9v
7U34OBz/rudte9jF+OX4vML55RtQ+NfTCDkxUogrWqJZyu3HE5z+BQyK2qFI96Snpjzg00AybkLM
poLQC9l9COMM9eLQhcYetWyuPR9HSpKJyJVxgSjZsTKfxSvsEdBmj8wpqKUqbxfVlp6yXReDn8Fo
bDEHwN1KZB4sQYRi5wtpsQp+Z+BD61zuwDKpOnPdVx0MAhwRt5JOLSmjQdlts0W/XuZM1MmvqLmo
jb75E63ZESnO1EvsX8C+8B39Ow3lzyF/WC7T+1NprJS9UR92DPbp/WgbnmmsKRwh+vBSgo4mJy2j
pYP729GwauOoGARHU6Na2jwIjPzQYCFnw0R9Bl/v1KZRKVziwx+faHQpPP1EzyduMWetfhsmwpiw
jCdhmFYCav1ch2/aCjrO6uOfJf58lzDzNQ8cdTsVnXVwR4+XfHZqKlRF14816jj3QgB6Y4n2ilFS
gDi5SfZY06pe7RxzdJpf69pIskfcfMr8QSL2gNNpvVBFl8yW9C1Mti5SeqzWN++xO7kVJaWMOMrT
3YCtcaOPCH46Er0Kgtv1wfVZZ3t8SXUYPcSN0duGPA2PkwI+TVs5fKzYqBB71A9yldkdKGEWSgK9
lIkCeIH93KLHelOJrkKYzinTljSOJJRDV1op2ew6XLGn/HC99mlacbynzmEmtvEmxJVqfR1ngjox
VnIdqfUr+5JN808+oKRerB8H3WoIj4J493Sa8ybNu76/twx8pLoBm2iXU2fN6JBvcHv2Wjylp9hA
hUnN6c8lNgjGQ1MxVDuh3vvpWCXo43BM7KRpVsnaEwOp6Q9HusT4ev88r7+rSaLtbOoMN9MXXMKY
hMP7PYJBihq7qssM5QCvAIWieJNM+3Cc5Otgggk5wha2cgYQz0aMsnc9sq9Cah6C3DHUrtjtKfPg
CZ3NS3GhfTQWw2wvlU9JUxaqmXgUq6vrqLd5+as50LK5sAHn6l+tfpr0aKtzqMEngRJeLRQAHBSd
mNYyOrkfjfFLbx0Th4NRmen2LjELkjjRW3GskyQapcFT8ctpgVcMEPR6XKes6Rcp7cDD+XDuCK4X
E2Kt6nV44Qz8l9vFtSR9Kyymkc7iwRIpDv6G0ch6dFTaEwZO1fjy6wHdMauu8fSOuYh1MW/MLdr4
h+vCMhgzrvSCvAqZwIr4GoKoToppczprHx+n05taStqrEZzXqIldzRHpmtJNQ9AzSxNZRoWo9RCn
87u7ieNEqVW7TUy0mrVujfj2NdKxWX2OxiKx2KAsygsruSPfQGM9cCFabWVHT7J9aBZc3ATkqoOj
zWNMk/0eiaPpWNvHjbiG9vcq4FK4De5OxB8TufqY9E1oGEpZ10iZoILCbCo6W3E+UBDidyqzul8L
sBmn3WuIKpl0e5UwEzcTBJTa2GAdjcBqzAzASN0UqrNPQejaLrpckQKf+wG1XZt6+03q/ii/9NR/
BEPTL97N8NVGs9e8iBniVc0HlTjVqrEcUnFnMp1NzyivjgfLti28Zlj/YEQ+Ye3bEwnzp90TpyAo
wULlqCuxsbpkHdlN4wR4JXEjzdFd986UmKoLwIaxG6WkTLrWgtA+N9lxOh+Ynkr3zi4LTZrhH8mf
DTsn7/fE1w3obxZmC5MRdCTYaOOYMB8KwqopEyWh/5Yp17ngWAD7ula7RhnAs23QuVUGSXSx/VZ/
yb1pl/LjqRnaj2/ePkwh7tgZ30ZPRQdyDE7hfGBMBWXH0/WcLHgcLkUnTYiqSEzdZ184ucKUUlYA
lD7aRDPhHBBmRlCQZx5GFCTWZjf4DColBPD9l5z6s+6m4hB2poZLeNTvFCal8I46fsZYq9OtUaj2
e+KxyAhzHiTJr4OnusSiYBNWjnfy00gxNvamaYH0FzbCN3x+R+jQiQlHCQuk9RzUN7J77q70KFw7
z8jrTLrmLTtmIv8Fb7L0LRDgvrU0kdeg+Iq8JT75KIlh5gM0u6lOwtGBne+LEme+LFg/zJ6sJ2SR
9amIneKywb/unva4AZ8es0R2nWrhL6+wAV2jxT+FRFHS+Lxa/dbvP8Rx6EyReLyBIPnhFYJ6irSI
beh0eQoEdEXPpYG135Mnf0//8Y+lcPCWjI+MAtzh28SuY9qWlIeumVZmFeQf37NMkXCAsYSuVngB
41OaChEBoiAnt4FOFDLrVr7qReJvtRQovZ3Yk+CIGbF1YhFbEL2ltHGgovcny7JdbCra7BNHoGnw
5Bf4OKOTyvs79vjS7J5Jev7/9/dI19Xv4F7MHkxEMUqfTCtbjwjJwMp7Qgp0+EM7GHPQBcCIiUPO
8ItA3q68SsOtveK/8YJFlTxJ6Zsrxsbo65C8apRGN9sT84jHSZmvAzcItqVDmb5tIdB/5NMq+haC
sVOO6K96ceuTASmdJXft4zzl9a8wqWoB8g3rOm0ruFbOohgVoA+qOtNRPY1e35C9G06D+Prrnz7V
2H0o2unqtUTFV+zXtEEsyETjgRTYdwxY23/fbcXhUq/+yfK+sUo1DkiSIWU3KtzE4xOFAUlBwnXn
//Lx7yHLVhs0DYRPSdFTCOxNgudh7CkRxNa11InefOf+3agef+kAVZfW80rW4Yu1WFymkEN4psq8
1j/a2csNx7qle70VEDYjbbIrzeX1GcjvX7DdZMuP3AB8UXeYa9hfqk4tCEX/nH1w4KAeXiQe2YkS
O+8HE0dgfSVrkV75MAMFxBbhZAIgXhTqyLSumbkghGrdNRhVfhYuQrHJeaBa5txGr5qsEyrbhpkd
JoxIAerM+ba+WFvQE8c5Hl2QBZqU4IoGkzFM6pY6M3YYlRcFHwUZ7m04HvNPQE8y7BZaxCJixIYR
6jNq6dzfxC/MM7sWWOxokwmY/PuO652mfyDcHXe3j40lWp7u4ac9/g3nV9WLX0J6RbxwZtdcOnIN
kU0xoRtHEeAukOJrw7mS40nylcWnKBUJ0Ya2ROJKVnJKawSX905i3Al98lx0LZ4Kn7dm0WBJRMHW
7yDrBHqpBpqsLZqR33sIgikqEUACezdXAKOtnqszge0RZLu6xa09qKeyc/xw6cuzEc1SeHJWwdri
ibK0jCEbhXra1J457fmZQ9vZAkk/q1+snx79T1UEIUDKJUXvSVa63oi8g1ZnEHMhZaqEgpi9ouUD
Ak+48JS5xpBNlGjZcaa7tZ0qiQDEjPZgwrln1fQ7gEtg1CR3xwcpDWUD2CsZJrvbLb4r3lgrAPJh
KH3LsSRekKMm5x+qNxcyfCiGwug0c5cczoPUpBxZHSJMy6SWzCKUPNrseCIewIhpypEPcJXSUxh0
bIx+h2PImikYyprLkh0W+7BlN0fT/cc9gLWx09nWB0XdVSj99WJDbabBbD4ERofvMCiGuOd2Qywo
0wwEp90UBzbKoIn4GrJHqXaScNpjeGGaILPrPKKB8d+p4EzVmrpi/ACVpxxK8gDZyo+D4cq2gPmq
5kh34Xv0xO7AtIWEnzezAeT6V6QFpf2xJDmMb9Ky9w2h1fFJntbjXC4LRtFfWXDQSYxEKLOdnMJk
kzc9LptzayxgvVgcC8GcFuRZ+zGg4PBzf3nRsmimVdfSnnyrweRCWO2rGEujNu9Xg3K3rV4CrJjl
ZIZMYflWcjkYtYvGg9KqGSn1DRqqulCpJjwFmys5gB3xaCHQsASI2l7tiNodcML2Ntu2NcPf1PYY
wZl1HEflB4l3g0TH7G5RaaAg5UwOBo0LpREKhPNYC8sQbMmzW6l+sjB418LasY7hqLjStZtzuBmR
s1S4wZptWxiGV2w8FUDkAX8wTiXi8EVE18mcBb2SAJlPW8OgfC0E9SBqsVk+R/41JB09jKUMBDMK
XtK8/RL8S0LACzEKwm1p4H9oX292B19s4qDkxyEcaPdfmzq4yMDUo+VZQsXtg9cG3KBda2G7k5o0
PSXuMtNGgseoHiNBFNjEqyufsB2X5nxP1dGSXS3+lq95bzPJqHZHDkvsOKEkaDX9by5whF4yf9cR
ENdbhCoiUmi98cPv44o+qn87KHJiGxLBHOhwiynOZ13H15fJClSXx+eEjGS8AJOElbkCEEplEUPv
d777tHDUTUcnUxi+Nt5KiX6x+cVPwTxlOHEDtWFoOo5LR8rN86m1MGjWojWlKx712sw7j35/hce4
g0uhUvlIAP55VogeKrE58u+V7JDrMHbB0qOyJhFOiDQTc/v27Im1BCNJcmjPxS1XOW1Edz9xfcu/
Gy9Z6Rex1Vm7vx/BScw0DJjrt9g/1OJab9C0M6vhhUxakY5vsh6wW6Go5/yXgBqFBm8oGtOUtmoC
nKwKEV2h5DGG8RuA3JjiqKfE+kGRBWKv8z6iY7zm7z50VFgxbAqTvTtNNZiaku56jSCARy2Z70s7
CmEu7ZhOYjRvupMJ5T3yRgpUNjmpNiA3TqAsEndbfD/uoJ23lWMm+Jdmx/F3IXgE9+mc5rQQxhAh
rIrp40mcEEiBaaPoUQbi3ll5fZlg/hGy8K6tPBOGGPFob8ekjcfu1GYHZwC72bucRtaVZ+gXGGjm
02QXHAAp8HcewQJX9OzM/STi824yIepWIkByJfcpWOU+CoDwmvxznjgeVnjajRw/XVTCmBRbJhV2
1HNkx5BRmutU5IGgeoxeB71hJO01HdujpDDvgFEIIKAjyQadNPBIgxaaXiLH76J6fQZUbaZd+5kt
H6/cANVkn4qUi8IqqlapIjvujFRAU4ZwjqnaQSvm0eUexF5VKXVWhXQdKDSru/bUoNh7nO17k82n
BTv2CUVQO8hDylqd0IELFWsfUT+cEEWqhV5tq1w4BOdO83TAilHba8Ml/E8FUDdd4AdlEOUamnvv
8XfFPVsGlhK02UVWfaJrKhEOVy6i0Tp630AGq8k2WHzs/XiAAvlnz5L6TLPaE8XXzG7T72xDcgtp
fTknh5fa6M+iUawH4AIsMTFJGn8CMKTlZ4+IHPRzmSvlLOZOp6IGjWeqVoRtztXGtcLGY/LfeEfn
+PyjQ6Qt1DF3GL+Bp3LPYo0XeN0Ng09cYo6SiBINkE4yO9b/Gm6cFd9nTnLsRVBM6V2OtlZdIuEx
bQA8vAXPm5k3jX89QHnRUPMStA1KqexT3AgHe76mQsWcoGWK709lXx5EgFaVAp7AKW0wsmGlX2/u
DoH8INXpaJoNT0gvoyaky2t1Iz6yLXscWZ5tW0zHNgbKW9baIL6OwUsm97m/05aaVh7aS7uMs3OA
p0KUFtjOaFSuzNkXg5za+jcB9BaxBCMWvljQylVYA9r8DtBB0UC9rmpf7/vqq6pyk4tFtuGAUbN+
WTkRFRRumCHQvE9yeUz3nBh/7ru/k3dJTwBPQt6qATORSyHLu2YqQwRsWz/OP7GU57Uo2kS6KtXq
43vtEDsWjFNNcS/BUq/V2IW9YAhMs8LnYoYb1VC5776HDtBlwyHDsrwJUcGdojYD56omoq0xdwTf
Fg4aph6PpRxIYJTUnOGcBb431EpoDZ7D5jOpcO/ESYVB7ZlVfC1rHxuxpw1PxstAblDdR3+DaBeR
KkdLt0fb+kJ1bd7srsTnzhzCYJmfPW0Nc00w4M6kefO345rQA4KUniwJ7ZfLEvFPT9nzYBqPE3PC
sdnxZWBWkc5Blm7JZx5Kj7yZT6Y6MOz8DQTrwgcGpnYq87+kbivZVdkbgL9eRAA3GH6VLwjjCoB4
H+ha+h7a87/0d56y+Plgh0nGwajKtC2bIZwWE10wgJYnE+nL5E7S2ppBBzTE59qcpc7P8HCYgfw5
PfQgzTrnMgEEfCs++LZZ6aDPwfWG0P6imc7Hadga3Rq9cECuypCUC40s3bXpdrfoE0qQTDzkFpfh
r56nOWB8L5t0duTzeYq2nDcFz5E38wJhHtytgCkJV/MDHfu772AHQEAJGrYJDaakgkOuGZqP9dzg
sWYI9VwRfO6CZH77g5eKbxr+LDR1p2YybJSRgIokJfa8KloZS0BI1IEsNM2FmW/Y02EUNYAHY8JF
/g2rG91M/6/Fz5qr7zy/7DQkwMcNTHlLW5/xNLOoxbdcBLeWTAcqG3gEb+5fg12knuNCDFvHGbaL
RAmzlcJzELfzYykvz6I2jIpIT8/ERiczp1sPM1SS7BLKq4C2FL2ZSZE16biNdHKoO0BgPNS9+7oj
ZEHsV7LjOqipnMeB0LkCwvVk2/VHgCLE1sYzuKNX+jb5tnrF9X9l6ZdObEXOkawYnrHkOaJPbN6G
l5Ex9XOXI8YjxJENqExqS2Mr6/pJf346PEdwPc522SgFSr2VHRMmCIUySBolCG0usVRp0BYz4Fzt
dfVNAOV7cuzRpcYG7lhQl6t7eQaM7L4hggmPJtD6VdGh0a6nkycGyKGgKq7o8o/5evVVU59pqkDW
/U+EurGZNVwhR3pa5CxhRMjDhNiQMzg8zUfe1tWmSKy7Zp/MNhrlfQMVMxCECURG3LSD66rLpSqe
DOfdzbmG14wVDQoSMHnF7gmTmPoQdeboYTuEsQgmngjnFIzlASh6fUp2vDndq6WhZfgH2QmLRwgv
4vogp+iBj20Og7ug06Sv2pCTJW+g9sWlOZ+FcYzLGFrTQvKKLh+w3RRs3H/y6K/r5Lxwgs0YZJJk
r6GgrRAciHPl1r9pdoJ9lIHUx+ZxjENh+doNPkw+u5Tuwpq1jEUbkvrpvKyLuR2H9dlKr4VJKLvo
WfQm5xkmNfe+TtQmKtI/flEoxGkCguJXg9gM2i5YYvy3cXFDjSFTsCd6fHMTPGTtUTfdDzzzbhfg
xkjxyE7JywJml+HbAQiJNHZl9CLQRzft84lMGizRnul3QHF9eOUtB2eQ8nnCEphu3v3GVfstZ7ed
2di8KT/Lqvg5N7pFvWS/oWh3AFcJB38oKP/jEpXuk8C4AMPf8bE5f47rFDHYk599pp32GaEJ39Ay
YXEcAKgbMLa/88NXackx10inSAK20f8axhA4Vqt8aOr0n+DHShiqdCAUDDtX6bs1DodH8J4P9+2z
o/RFpvLeBjBBGtTl+ICEvZGhMJIX3QDHe2wvmiWcR2qdWJnjOWvgLiG1bVUFqwMSFdW6nQr6V7Wa
EBXRnZmBq/WGEy2PgAKbx3SnusX1+xWHvmgFX+aOLMqogpNCl0r6zodkezM3cocZ+6Oz9GE/1zWk
Ypfh2kljcWSLcGLglXDoD98ofGqVfZ3ppxPTTl/lGM98vNUjaDLGuHcom37j5+f6QutsxDELGIWr
NTrB2B/W23K37pxh1Do2jvqBubZeE2ghEIt5+ucZaE29XqDaCridL+va5C/NgozRGLLcECoLaAKZ
NTAFpXdRBl2IBqMdpoJr1EXlH92OFmqFNNo7/PUgqxpp3gjhe8UOnMJkiQxrOU8glU707A9m0/KF
3N45Tl5DUartp4C/iWwoWMMjb8sH0G1OuepcL19jFqG+MHCbCMA/cDRDZEb7vtPkRj3XUninNUv2
ZrGDKRzSNrLiLlWmG7VTb33ROPjRiU3JDjJrsq/Y9xzvl1EtAkujxQCyAPvcAca5CNu/cj1nUrX3
toLmMlzXfBEpnB7RLkX0Nkmr5npkOeAEHKIklN//DZOCJfR/j7YeMHsJ32ABhd9NIMa1I04VGlZq
IClvlI/+4hLmtMKu86gjr3fPADd226OkBsIk6oAFzLw1fBaUVAwuj1eFb/ISMIMZy1KLOK4WStNb
aVqazGDYmLuaQMzB6IgJI8CYWExf78v6pjdODxbJWt3r6/NjrM7DGjFIzCCbJfBBMJuagrhkwQ1o
gxBop8rg0zM8o0+g1zWa/5dH7PgyS/biI4ucUfNCBWLBNVXVoRopLF1bnwSzhaRQZ4W0YfKwn9gH
ou1kHDEF3n1uMf7mFMW9RLHGAa27p+02vU+OUFb1Qp/FG5+8lMPQzrWxVc+4V6qV4TAdtEJOhSQH
heAFw9SvTmiYAR6BgPFI9jmBwKheEFgStVOV2r0gdN+EnBMIc1QufF3FjmszpK/svGcdQyKxzV35
YN0N6hXRURE1mJjyASf6uaeEtBbcgnSONVwwNEh745IxGfkkJMgmylxR07wH/bb0KXk3cXojcdlp
mSuB+i42BmN7OjfzkVpXsYheuTJYWieUpVuWRJPfTdxnApiWmGS1N2YfB+107Uzia5IrJOgdRZLV
0ARuweRIklRFBIml3WmaheTtKlCQOOiM0L4z7JTNzlSBtR+tKBZgriPLMnwY8jZEbR1Nkpd4U/zE
abulgw7hBTcrlVu3Ws5KkzyjnM5SjNexPzR83h5povG8KjL7IQlARwLotUj9/BnJ6WMocGJ2lmYV
3xeeYDph1vezXSV7tbwhciel9R55JY/ALdnUWjOmn39ACL0EHytf7AsB3BZ6EN5VnyXR7fPg1UbE
nAIPccpjXBrKG0QY8L/SjEbqHr7jwNDIdMAXbjp8OOsDAFQu02vlpagXPGHt2Nef0crVENbFFsJE
/cVCyLAcA3F1ivDjsD74MuMM6MTCsonSMN8uhRfFjxM5bPYpzo/oCGLk2kbrh8SKeWDjvC0cv7Wl
dxbHamI3RX5/tvSD5lIZCG6cPBzAXGlSfbD4wdFgueuTQpuMqMpx8c1nKkrO8vyfChqTLcMJl8F6
Xm1AYWiCuEP62oS9Fw6UGQbmOANMwSZy6Lo1+zapTu30rJjKGRb+1pHCDn7kHnSyRRo+af5zsfGa
BGvrLqXC3NH3DT/6vJ2MTtHj9UdCWy7jsWfHEa5t5DmUZINpWBLZ/fVArbrmVCGy7fyS6zz0CIxN
m3NWs/VizlMSmCJKecxfwikeGmS6DGtZMlFRfh0luYVptQEy8GJDOwJMhqLadai62/TLicmpsIpL
3+j0gdkHlVlBFDC55nSgR5FikIgkz2FF6TYDqZRBl9fzvkX9IlHCviPhUGR2Vy6ilDnohcErfFaS
I005AMUtgwJcdA5Gpb9pCZnMAWQdF1p/9BBgR9tWzQOEusj3HQZCDEQkpklZTH/wt6KmA9c4wn9T
AaHOvlpcF2tYCSgyz7eLN31dRUuwW8et06SvWJJSnayunPzapfM86e47m4w/QGkfc92fY+bJNUgt
707mDdSP6l1iLMUyfXOhu9bmXwT6YrFd0exordaQZxDOsp7A4Hd9Mvi8akThQP2aLCsl8yn0GU5M
TZ6+2oUYYLiXmpA4Na3MOywe1faADPQ3MDP1daaE4+lVYlT0GDVdrsz0oy1f7vSs2j1bbZ6UuE9e
sUUYMznxBisoN/4VZFCL6lpl7N/cDaAiKHO5i2FUD+ZXDQn/xCChZP+W3W32c8jGEJjz7KY3QLEI
EVtJxhzV5jY4SKN49JYNq5bFPHHheC/0Fs8lzI8uM+rB/a773V5VeOKl0W9kBAvowqpJqW19jRTw
QAurHZKcu8GCt0fhVOZMSNDAa6em7lkAZBh0VJ5K67idaIfGMU1XJz2EgOPw4petA9tKBs/Vej+J
PjsYcNj0gsd/weU91ZqgdVFGN00ObQ92x3d0DicinVfO7FL2btk6VCJKnXIiuVjV38rMDWkjOfgd
DBhdSURR5sWL9ZEAEBm2OiTmlZB4+zIWnKHCW+hh2J9kcNGkqELzH5AO8ocmANFXQfJnS81AkOBx
LPSAO9xe+S+lbZHKJn8Trah90KydHSoOrbOo9GMryB2jZSMjB9WTLiGwWJS49XBD2OMC8b2Tavyt
H2lC31DhQ2ihY2zQ8rQPAW1sOT2Py2DFBdAJ7fEDvjcfti8V3ifO66T3nE8jdQWkD2i3+WP5+y58
xvBPqNOuui5bzsadz7Z2mAzIe1Cqb5tdyrzkR7dqVDC2MIse6kJsAM6ZZML8FCLduYs9X6p+Vxtb
EkgcAT2lh/UYTEMmDRC5Y3/vvXOl08vobr+Exd9waUV04D3v5MaEIzMJJx6cDlUd3aDwFEecKIy5
eBe+bsHxUvwM0WYj9LO5u0OM3vJxAaD8C/Ah6BdaG9ANmWXzlBqCvNjzt2HSdqXDA1UObCTXdHsk
njUri3Ndcq7UnAbSIGnRJyji4KFbJS40/+mBrASccFrtS99tyxr507/0ir02XraxqlTuxriuhVTy
TzvylV81HQlrqw5ylZTa+2HJnmch636usEDKgubgJkuy/QeCtLzaUtM5FHbve9XzUxXZAOBX0yyx
S5T0ej436LtE0JX8KyBy+9Wi5bnH972X0lucyUa6pw4+jtufFRsxAZAEaAUd5liDR271So8/IdqH
iGqW0QI0+xtvxIP5BqBrNmNHE6GRedvT8H/CFkcaiirh6JZF0Fv/pHSKd82ac8MTnWi7Wfa2RF5Y
ZsayViXYw3u4NKo7uTLjRcHxlEjSuqYPTPUEciptgsc2A80PMZtpgFv5Pvfd1Wy/tk1L1qh7bZqI
yR+O6lcmz7ng/TrLOK5iykprXfJpNXQc0qAu2ucUKQrY7TReGbKXGu1ctyr2e5KblDfjejExO+RJ
X3jKTMaz99SkaMEYM0oKRpRi1G5zNx71EKZolwRdFTyjOxYez2fOvujwOtKo91fH79iMAUh8d/Fg
Io6HFp/bX8VPjxNP+ZDgrjJ+2NA7sa2CSXoYBTKEvqsjDzVwoPyhczzmHRrNtnP28YvdAabeTxTN
mZtRd/csAhI8whuUDNjhZOpPeuUgIU7e3GiblmIrSp6p9zluvhedTH5eFuIFOyiGKlrQL/7TtCw9
F7hFvAJpGPbWNdH8UTWtOvVhTdX/v16oKuhtaeYRzGQg9YUpU6GAA7cuWQrQKpjnqBqERgxFgzru
TNBSmbFvUqdPVERYR+fPGeD1StgjKE7dnJSlDqxaOv0MahlH5RoVjas9p8ZsQN1PfVrzHhAttgfE
h0hRSqGhIBSULPsdzCy4p1Sg6SneMwdzgDyv+HPL09pmv65b1QuL7pFn4MUWQxc1tw45lrcKTss7
CJRTkPJdHRO3m+vLr7jypl4A3h/CSkLHIMEAeQq0LCvDqK1fTUwxxP6IZpd8xi2h/2rp4TGirZgI
TFopLpri8PRzmgAfuW+mY4zJ15icYxBW3gQJxIgaDbHWtjduJqpnBAc7ce1S+lwYYxDNi2RSyCDp
gAtObBigFi3um/xy84rc6L5dmrqYEew3OcCYLMgU6RFQMYanh/dh6ZWIeGo4LrR0AixHKt/3xaeN
tsGWLLv+ukCwM/VoY5IILMTJTHCw4QQimtZ0XQqZsC9wUSNg5hS75ECJbIqu1A1nWTwCG9GDuKCA
CA0TEzm1uqIrwf3SFxbKkzICB/E/BYGs37j0dxpmW/OBRtopZRQqTw5kHd/Sbujj+Ou7+Q9WzrBs
GzF2JU4OuQdu4kiLAAXxriVPQls2B89ruTj/+WXln+Qzed2jHabCjqlRj/KXD1XPmTQ2xNBKDbdi
VqxkOg9et6kzR92nPQSSB9usF/Hm2fnBCNjkCGrl5C7BeRFVt33x5mwMmKeXqO/ApsCNnFWm1+Mo
9Bc0U8jzgeO5+W+0pSVdpHNqfCXZQWpSYIlXcFBJsgVbGlBFqNdIhYUBO0i9a90QzEVH5a9BmlUv
z/YhPZOu5w8bDAcIYxNBL2kt49OYdKAz8Ns/VSciqe8J4V5HFuTMJGPQifSQq8tDmKEZXiNB33wK
MPfwUci4y+tXeomFN+RuG+JAOVGQ0va9npMjgK61nxl7C+DprtAo/p+JNKz7LwNuhO1Ghm2rOcnZ
i2+gbaM766+pe80ijcq0+InVQlxDqGc19mj+kfzay8nvr1Zj7SH7ZfH93p/mlDBQe9G/ZvzNBHXe
QOHpxZw43wIVG6+mRU+kgA4xmT8FXoFPtYZDLYZ3tBRMpH+zRjUr4UGft5O8UjRYBViEYbNcoE0v
D1p6/aCIcBnYC7SsuFr86Uza1WWjYCiETcrZpbi7a/+R+04Dd/b7PeU/dezMUhlXG4FiIcb1beaO
fsCes1DkYhc1GLWp567HaU5UdwMm37tIw6zR+53B2PnUDJj4FxTDs+VeYcNMMKDrxTDzZCNkZs4o
QRaH8rCvHhyoG8grbn+7qteE/E6Q7x0C+TN0fL5vvGmQBcuDssTRiQT9xTDzln8dtyPfEDLwFxB2
1nDaMwbuVKtRWldVkKR9lIJ1NxnVaZ8JQ4uw1fmQ+pmsGtRHWwGEfauD+UsSRzFCDDYoc0NqRsuQ
Fb2Z28zgSxrkVl/hQfKzetolLtqgvTyqIRBow3cyuTMclvKWHaOA5hteQ9dcUlSDm4WAl3aWFNzM
yvFKR1iLJB8Btv82CeoSSpgdnrojQHBYtW4IQYaRmdDMt6mRs98tcaR41cdV3prPPurulWDm8bTO
CdkL9R/6jnA+k9F1eQ==
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
