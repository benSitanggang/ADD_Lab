// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Tue Dec  8 20:24:32 2026
// Host        : Ben_ThinkPad running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/darth/ADD_Lab/ipRepo/oscope7_1_0/src/blk_mem_gen_1/blk_mem_gen_1_sim_netlist.v
// Design      : blk_mem_gen_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_1,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module blk_mem_gen_1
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
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [5:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [15:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_mode = "slave BRAM_PORTB" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [5:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [15:0]doutb;

  wire [5:0]addra;
  wire [5:0]addrb;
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
  wire [5:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [5:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [15:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "6" *) 
  (* C_ADDRB_WIDTH = "6" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     3.01735 mW" *) 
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
  (* C_INIT_FILE = "blk_mem_gen_1.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "1" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "64" *) 
  (* C_READ_DEPTH_B = "64" *) 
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
  (* C_WRITE_DEPTH_A = "64" *) 
  (* C_WRITE_DEPTH_B = "64" *) 
  (* C_WRITE_MODE_A = "NO_CHANGE" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "16" *) 
  (* C_WRITE_WIDTH_B = "16" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_mem_gen_1_blk_mem_gen_v8_4_11 U0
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
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[5:0]),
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
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[5:0]),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 21392)
`pragma protect data_block
fHGMMxcTM2OBw9O8G3UU+cZZunntQfhB01XrIsfYdQadhDiEsfZiBwk67zS3sNmT2cRsaDDoSRpM
Q6H5IGIJvCgmgnH27tQaAD3+sAY2X4KBr3bMcsj2msQxxAV8I8tXcpX1WV/32CulLq7SmbV3rDMY
juJanPmklK2LPoR6TYhXi9hwyk7ynVHlJq8BchOqOCbrcSHHWEPxedWA3TVgMMfnE7qrIvD0ut2R
GwCGZLg5zylS85OecS9XafJNG+R7OkFPSNGc/KANfq4Hi0LsZJqlc/YYjY/VQz7ebpbaQQO3b+Jo
5pu6jaQ5//KrrR2fQha7AvkmXGJzSJd+G4mve9A6caMqbVZa5/ktMBTV+6MalTfb9yTdk8vEnd+L
IY027PXUYBFIL7gaty0zzf9wEObg5/C61w0cffWRLV72FJBMPcu6ZKGUseGevESWu0mbtEK4ViL8
u95Mdju+2AeePpxSuvFK2rmNVN7B9yg9XJB2TH0ggGTkkbk3W5sQKROah5zMqPfzlX9309LaHGFO
r4APVp25o8zTzSNKSdItV+JWVu3rsDLXaz4BHGWMGVMSXpycqLLKAIOCt+qxlFAqtiTc8N8xUcKA
LIKbqXgk3XF4RkIQJVBYWZ0+JPJuFKpXiMtUGOPs30uySjTWl/qw5tmU6F2DV3Sh5I4W02bVYerg
fvqcFNhO7JoWy6jsHXwuN9vjdtnVqLFCGsEY5Gf+cR9lpG6n2XbSYY7eM3wGsZ/csTpdKpvVahaN
p8seAxCY5fOTQrK2024I7q+b4MdXKNptk7lDEdNZbm8tr1rgBxsPK+3VuP3ce9KeLTb38leBhtyn
3vFOTsJ171ghdRbNbgi1vzz6MkJw2xeIqrC058LvqqMrNq1CnUbFonLkXlTgema7w3nUuwMewr8p
rTKRn6EiDwA02VO/cXYr7zFkW5ra/1JF59GPOtslp2B9S3Dx0hfsNRk1sNFq7I5c0TRWfFLG15PZ
IUIIeMzi5d/ZBoMHpqKatn/H8lEoVIPGBpi1Ono31Ay/G5OngKQ6mCUZonivZ8d5RDcB7Yl1Xpb9
kz9MPZyl6ldh+cMnWjUr04KZPaSf+1kdirj6YCatFyIxTq3uii/5Y2TIqJFzTrK7UNwt2EFrJPfp
CNMqDS7pQ0Cw0SRnnjav0JQiF3BrR8fcIrwwygrDK1H4+dQBd+sI+Ti3Hs/z9H5hwoANDqL816bP
eveFIWUYkNCmvD9DDoda9eY0qN8rky9GE/M6fAH0U3nKLcZMeCEKrsdkFS1chdIhIPSKd/qv/3Hp
jm/kkQKq61uyyc5hvOvwhTunuzdnjkJxCvOpzK1fhd9/iv6z07QDW6oTwQmZpfEtkvoZgbD9ZQ1I
TW2MikviYVoj4dLRvZqXA9CJMAAu8/kNxV1HKAAV7G9VB43iSxpRFyJKa/AsWTl2exRaTWgNHceG
4RaKx/joITCGoCSubUbI+Q2ReOjxgtGlsQkRS1PcZuH8aawLND9/1LMiY63wjEZ4icd2EAnPNOS2
6rli5uiYdWLciJ/LwB2MW3AO8aKeVmiUAQQEArnBWuxXw/uPTYqCWPbJmuaBvyaMoOwgLrZxkeW8
L3mhz3hEIY9uxf77jujRGh1MZzgT0WyBtOkQeXTUPEwSIYSIW2APFSjxFL/Zw1S67ckqI0hXMZaV
pP5Hsw3cn7BssJfQ3baGcsSe+sRzzOypcVe3jzwy6iAdJFqiB4xSM/t2CNnBp/SEaw9hH2rDnPUl
61Zbsme0WES97WJ0skhIPnK1uATJyB5dlMrGseGM3BWV1U5ie2fLKqx/bH5si6OdoVqyDDOHJn8a
MapaS0hjhHfVidMTD51IBbcyrMyIj2u3OTcI+9FwhhPw43rjirwn9Q294KXWdwIqF2C82IUGIPEG
6c345QymN7TKM6RDd1W9COxMZ9h84q41Km/egwfZGOaii8XmhsHl0hrK42dGzxTe9thQwswkCqkV
sjzPA+nOmtYkimY9kOQGChemNdVrmg6fezCpd04w064pGG+vP1Gxr8DSrJhAUMhr7dSqmfZupnP4
dajVIBrBCDr57r4fF5O4Eylf7S1OJH4RJTxBVsGGnSETa6i4cX0n13D/yU/TUi3zxohgrRyYH58u
MCxHNuEl8Y2z1lpHlJJCy0fCkBPJXac9juBb6vFvSIsSRxNKBeTCuvlA9oeDn9u3q/zRs2FWXOiv
3rzpP32lDY5tTk4PlCRmMkk1ukHzow4ienrXW6exlxD0rJnXB+LmY2pduXoOQf4a53R0/vSeCOA1
SgLVb9a1NdIe4Kelgy54QPmDb7yqdhJT0sIU6re6vQuq1UtA5v4IdMEuGgTEUIrwOXW+7vNf7MYY
abDcEK2w5k2WN4yFPs/MKMGlzoPOGJnL33ZqezrMiBugwLUiIBhXh3YZEeZphGoiFuoevKZBCm2D
2OCV+CssCqycNj1+KnWrFaAuAAsrDCUwP48hoc3G4lvlyGavvZZqSozn6pG1mj1i6GRVynvswwhD
AQ7xK3dBh4RTcewKV5gcKTagM/Cvui+UQrslptSaMVmnKYPnhvV5VUM6xQjxgbi/5Tly0mqNo6Oh
ey4j4t24i9cVOiNwKvDEO5q46JyAkYVS0EcaAuu/12DMRM/ncizHbnGMRCic4t1l22qfUXFXIM+7
j6kUsWzt4MUQaXDHC4aOt62VtZWQGUMi7F1SBPZ3Esjv39BdEr4DYGw5q6bB8kkpK+/MbCO/ii4x
CLYhMQ0U/en+iXE76G4E/NV7xLyAksebk6gzbI5KolF8ugUwVZ21Xhe9yDipUdIwUZl1nD7ITDvf
b3AodUw6tNZN1n4lWR5xeA27GAFzXY4Py4RN1sAjSiWNx3BIMC+YCRDkzIydrBVLueN7+27cq8BC
xK5RKU7j7hdco2/cJJDRp+3HeGgr3TrxkfCmt0oMWZzc3LkNXGnuidoBbAzmJihMRJI90/s3SJr6
1nL5H43Cx0lceHf9qzjdJIcoyFvhP7v4r32jT1fUj37qKkrR9pOnAvrXkbkIAA4LtZSliJ0tnVGU
inWxbhBVz4XSbktsnfqB0CgkgueNsb3QJypsGoghnCYL9wW49nziT65BbmwF4omyBC9/ZitOIU6i
IOz3JSr7pVLxAk9vC4iOA2OZz0YiL1U2qSthwIyRxSQAXoJjaEPwd8ynz4ofo9HMjBVIk5I1ZMCr
EnhPN4NqK5wEMY+In23dqrUKoCLjeSuWoobxni+99+YiwqwsKhegS/D0NbwCLNuV66tenyWb7LAT
josaDQ7w2SydC5WZD8mpgxzdNTaoaEgVA25zCoHW1tMKuziGxipWmIq+DVuaKkMa6jbmOwviD8zc
vwuYzB+DjoQruYyCWYDlgcufUpg/xmAw6g0FBS4QJHp2njTM7nRa9U87mcZdJPIrgbfgud0nqwyY
oNeXQS6QVwAEaz+PWfxCROlYdNVDo9E5lTu7a6EdpX1f1/DWIKN0ORnZONPygXK0RIc21VV/G34m
MkorMdPw+kJ0TX8fboKj99DBA0pI/e5XC5elqIdImdmos+N7DAsWzAbQatyEtC2LaG/wk4uBTtoK
hL2uDfOQKIEtREdAM0o6KCFIasJQV+knOgQTYTcdKqe4q1pNMA71Gsa4MjUlOqk1drdnYg4JcVae
kd6G+CENb82nfOIkmlyJ312y5vrjID2Fy9ET1KJeHT64WOn2mhOsJxcFPzwdsoBUeZid+ifqt3Km
Xl1Ky28kXDoLuOs1wy7rhwuE2mXtPTzi9QwzV/TjSzOcFY/Rum6Nt0SzXUhQeMNZ6G7GMCyN715B
9AnuxDemOAu9C11u+Jp2hb0tqjN2mWr+WAlws/jDnfK5u/7P0NCbE5JAeeuLe+v6tk2Zmi3N0ge0
pr6tT2tKjKFK0NvhSvCVM6JYz6mHb2k/8FLmtZWUYyBpTNSmgYCNK9BDWrot6yz8VUXjyYDNjWxc
sVUjm+NWG87XrH/3smyc7A4H2R0x77fLbByJ2AsgztL4uOg2mekh/D1camjoXDYiG77OJ9nc20lu
+0boBhPmp3xPlOyao6TfSRrw1ffwkFRPHkhfhrpXxziMGY0U+VCLbTF3WNKellcGzJTkC6ajK3Rt
tfypOPc36QVyb5/neOhEVfAjGWsUTOf0rMDINbOjOOD2GjRE3OuBtBBPica2PgM0yiPs8nrp6gpn
DvJBFp1pJ4/BMEgR8eFToBDvbbGwEuGDCoaTMBR7VfO1COZlEK1XrqzKkOIFT+qAILl+HzAaVjmF
DOw+h4NgV1pupelndD1000TI6XvCVXoZIELGwcchMUxtgPmMRYSWmIcQCbm5x8hpFNOs+DFfj1LU
HfqkY03jU/OuN/0mboOyqaAqzK97lVE06ni4hOnm6tME2wlkEibC2hLiWl2P2Bo6+1Eu+jrtPDQk
XNO8/6jxdwiR4pgPVEzOxMrZPRR/R3flaUGaKXGbZ+iiJOqI5gdkKaAn/oVXuS9Lxp1eyCs9QDo2
wy2vOdm5eojO0QczHfIhLOXOuDVoUfJ6wzDi20Jqg94q6UGn38j08fR2Xp3z4Sx5w1aSnDYO7A89
tdDPZZ+ay/yukBtpBe5A/RU4wM+xCT+xgLHpFUCCzpoZgzbQL17sv+dfBFB33LaBxWrfH9JG3xSm
sOuZ/M5wBrn5XdYGNXHlQvZjpnJqmlmK2tz0E4JF+cs0GLV9Fctm+RZVtL6IZz3y7RSxXSsOr4ai
aLUhHBfts752H68K/E7jV/Svw6sLq/KAy10IgYZPC6VQkLo85tGB+3XAQt2Exu005D46IkZAZkcN
BSsyxQAaG9M5w1/MGTz5i/iJnc8TqKkhlAMf8lsyxdR2WRzig8DsxGvham1/G2OPiVnuUV53d/dL
Tj1xKrtp6B0cL4tSz1CHR5if4xYgEI5WBxSM8tVQ3Jflt5lbkpT7eTmk3HXXNGUHj+VgxdSiwUjj
cdKo/6iYD9c5SLicoNzDc5QkPS6JLFdgVNLQG+TgTaJYQE66nVdAhuvtlp2FGZei5cN0Bqb1/A47
cQPsD3k8oUq8EK3N6p1DCR39Dww+wzfRAipisH05M/vhZqfRSy/fvHECbQUuX79O1dndvQ4GgLgT
rMSGyNQGAQIsT0SzCHyvqWI1OGA8yYkAGAiI5jLXjOyLnhb1V25BwQlqmwmhKKSpo2ayUboXrItB
7c7mwSxwNVXaQBWOL+jYd/rjMkkeEk4bxiiGYk3tvSLbAZKmF9ycJP9TjzMuVsKw0uJMezCyJ6o7
6dbNeL0/KFCN+K4iq6I3NIr7lniz2OaGabhR/CZvi4ga2YQTc63sZyRq+46xtgoNuhXQKPYg7gB4
pf7/iRQVW/t0d6jAY0NtRIVg0zhSHBjK539buh7wSvKuI6t+/rj2FXmcK7VWX+OyEQY0NnfYYe/O
5SNd0FeKm2Fc2YPgEOBjMtteZnXOGRazXSlN9gtGkKXtkZj5c2rBlCN+T4feSu2zvm50koyBTfxi
DLny2WB1y+RUarqxxgRVd7b/ikhXFzbrcwf+ZFGsCIrp95NE65EuhBiXq4iLCWFXfNZ5FUU7Dj++
ZpG79+0I0ehNOGzNIhRAa7gGqioqflPVgEvEuH34quEc1YdwVgtCwIFz0+RHk+K/0XNsMGQuvUyB
Gl4TTJNCUlWNIRtiqCqr3AV5T/TDtm8IcB2IbNmykeORtMis/Mxlb7V93j3F72X4KsUAm9AR0C8U
La9+OFW2yMNrXyNeBKpuuX2UwPCz10GHOvB988k8x2N3nXJIoxRf/gslyTAVh79Do5AlNcy/Qp6d
8S252Aliyj3jBwq1OXMAUNPCjEP2KM/z0qlgUHu4BAIDIA9V1Ab0G8wPLrlPgg/AXi9WWTii9Zum
0ZZV7kCEHAprtbetfC85dhsfQjAJOBp8eHJrOqWh9D9U9IxEipkb6c+qpSWuIrliRHS/rW3F6/5n
WDJ4M8hhctEiXygf4CD6rxiPCaOaSHdIyZcVIDbnIveyi2V+vhXL2GrvpFswdrbXdf4wqswkk9Fh
eyBx11FSYk1Zm0N3iZqZPSmEtwkUgU8pygz18uTPTXTPqGN/UEpE1tjLH/mLjKgOE0B+vMrKYsDB
dXs0759rj3BGOd4VXcjTXbbbj4otAvgnyCHsvvvtKhBWCyNu5Y0ezmd6TKiCP/P0zqzBpNl7vsq1
7NVx9/utfq7LwnRYJ2aE0d/74+dbyif/pWXlc3JRUachRV63dHcj/ClQZjxPiJXuBD0vsYFljumc
y4T4y2/6+G2T0ALpIEVrsWzft13I9gf5qBzHaKvblTwua43e8OnOqEjS4CxgGtZj9lSv4gcgousy
0eV4f4OyHDP0t/WNn+iH/PsL52uljy9GVx/9xR/Ng+M3RxwBy1YBhDrQbPJtAOFJDi/iCcRL2NL2
vPZJ/L4JeRdBZOgY3avEqftzfTnYe7/vwavD8aB66w1OfZNsjEu+hNjDSioNN7VHlPnVnzQXTqZ9
Co8KGbkpeRotaEiisQr6NO8uKxKEZnCU4lo238VB76e7oQSIaKoYe1mrinohTGwVPUC2Bh8tfiDu
e+tzjo5cbMtiQxK8IDSpBOtqAEoaOHKoUDjkbMoEm38L/mzAkbnzdT1IOC7MbtOB0J0KrulkyYPl
62G6jY4Ox6C35ytUAYxiJwCcubxZQEC65CLJq9Qk/k+UxHWgg9B47vVBrrVvLUfc0BkpJsn0OODY
dB3BXe5wz5W3juBNSwfu5vTs6eXooP7W4LjtKQAoE9jfiBDn1kQuc8ZNoCFKs3tOZHydJ7FH0YEK
PlJtoJ7lZAnuBAUO9TRwgtERVCs3uXmhWDLXB/Tgz5IYmXuye553HzpfT2DYlMpS1+x2YJBancpJ
HpTvn47T4/1xVVEnYZJDuO4s7tHvjOqKAXPq2gy6Tqbr91bob7owscll2RWvQcexqZxBbet8/Ghp
MHFTWrVmN5KKzZZKdpY6aqJsGrh6n/I1A7PiEijmMTwr15FOuaihwooPF54/Z+HXO6OyDqt3dxj9
nVYIZ5Fv3uciwPTF8zjeEDtkrXp41EkUrYLaQw0GuTRmwGMI7fUKTZiyh6cgbGZmIZWyQbB2h76z
5x0qmMBKhlxGN+rGQ0lYkyghFQA2C/XKWTErSO8mdKrz59JjytSE9QGUophB6UNOpjr1TMuqvv0M
lB2VubzbkBtlJWZrrDYeScr0khPGevlS7Lpo5uYuAuLKXgAvsH233XVATjqb0CIIKg9kkjCzZAHk
dlpjZqeZAUiit5qxZSsySNeHBmP1MTfRTJ6PpRMpuuSjpkJL2Tum9ieJOzT/c7OWSf+zhPSp9Q8R
rmxWinXv2eu+dq7dDViue0TFnIGQoVR2Et0G87X7QQbUXxDTG4S5s3Z3yy2kTUYldMQpmjnJP4MQ
LBzJSlahP7jBLekPWy4GxJhMsvsDv8jSIzDdTjsyEPvbz6SvICKCAA9K7WpQkxtMJ83sJ/rjHcmf
9bzggsmr+SfYk864W7OO+rzu/Cc06KnsXc6K1nt7qRRb5dr4xsv3b9OHfy6N95roP3y384Bgw+TI
XJvKAH9LE1xepPM3sQ2vTcqcbL26pHj+wLKLyOQ1Vcc6l96RMZX6C/8pXoN8i/o8gFJbE7oz5uUh
FfY0XXtANlTG/FLUBP07qreYxdlz07RD6SRLjL+kqIQV5qgSZj7D+lAJD4hfoMjZ3vJq3m2lFDzR
rtLwzCOIGG6oqQhAEhcstMFFSXrbUcOgaSxXYfT/NCaYV283vHPkquR9yQ2NJdAzZ42gp4IUNwDO
HTqAEay5fdY3ifnrO/vrvERQTikKkc9XprbPmyMQLSqgec2DjgLN5nLUsONNRReIOrFjySXThiLp
b3N6cd9E2QgY35nZA1QYxQ2RM3v1Ms7oMtJrLf6Hpis16RCQiRB82+QYZIwEwnY7jQ4q5aON/B3G
5D9b8SM51HjfZJvWdZYxsP7owWuSxF2N8IvTe5JERqpc39Sypy/9a8V/vcuZwUvIOFyWOx5A9ROi
A7jZuKj8wm36TZlu5faRUcyaqKOYUTVltvtTrE6G1wLj3T7vREyljVtfxJVulW5mXmP+gqKRMcQf
zNbfNM26zQNf5nkP8gxvTS8gm2Qe9ozzh0cKp2In5JDZ0n0y9RGnLXEOJTG3cnZ0v44CXNlbUhxw
2s0qjkfZ1wPtlXt0sR45wMCceYGdhUkNqPjSup8wmLMKnW2/je51ebWMYwNup7MXthuVeniiIYSV
QvSI6rnM+s+7Amlqv2AIrHa2WvtKmqQD1KQ+kor7TAxWsU9kBwN19tFGZxm7wsaHbEOA+YpsHJR9
OrAptWUCbYkxv616XgFZrT0vw9ppiNV7hVSUn3RKpdx77ygLvK5rusocIBogTjxFRgMtHSTkwdbt
VXFzK+yf+VcXnNrepZ7yWtX4AkwKkiiV3uxU5vUbobIH5QHOz93G6ea0xCxZPU04ViS0T6hoNxCn
cs4kFA9SkbQkmlbBPSmFEOYg39vafnSJHFrL1pAHga/LSaAahGTrbkZYRSzh2hXR+6X+UojJh+x1
Fuwi2SkzZN/irAU+eMl1vQpSqYuGaLSoehyZqzSjkrKobdenjARfG6hCElzd077QWWB45MOHoLya
qT2RD/3QXUrkNK13HgW4Js8i25EKl97mHaK4xtjl4uQ2dg5YkO/kEsBSLQiyoBZVFo8FCE4y4ywR
67rQQKHIh067n1YsAtBGctt/9o91A0rfqSRc2g0v1IMgAttLMFQSLa0Ch2doHfDCSsB09l8EHDuA
B9bBSOoWEMlmoA0uTR3vB5ZZ6hDwkM1upSgupJPYwBpesrc9GLEsM07vsnlUUILnfJ1K6vQgukLe
mwEUb5KaV/Ou+IDhHBmV6ZXjqXsxtZMjmMlLDwwzsliwgs2EMKzeCoWw4InNN+3EwWFFcCNxJXyI
PAtPNmOQPqcWS02QtOYV+kbXB6Av7i+nCmmIvc/mAEES/RvRt3bT2rKc3Zb33UjAsinf1nw057dp
zmO2KKjmWoiGyS2elg7zxutpCYCQR2y41u6n6O65wnJP1E3nf/iRTp0bEdzF2Pg8uLvhO5jc64RI
p89B11nG7OdZgPBMK27Q06GHXJPkoN1QKtpvw8ITJq072CMWg70d6DXVv6fLom4eeBGsOSuNQ7aH
Zk4XvwFH8SGQGU+CrLXumg0Xa+RpakjSEyRcs+6W4a6SKRZwYOA0SzFMAiEaB0rYGBzBRGWD9sjA
iFI8g6DdcQD17U+0pIh24j0QsmWueyoSctwAT99J9+eyxUP4jJB+FjlJHdlnVdH+cnxcpA5ap9EA
D9m07suPdEwlk593/4BdZgWR96qtIOW+eRgoCw3VLzOKgOR8kED9et+7x86dzm4b2TtBoGr/1pu+
JyhZEBUk+JhyxSUu0HoWeZtGriJBvMLcipPH7WzjBx/SI83NFvRTLsxzdqNgQVrqkTBrK0K0Iyko
gLnvqiPPGQvxbbtrMI6VO+wI6FWn60dqsdSNGSZte0dmXt8SZ4WQd7+mZ8//zt2zAal+Kyb9/CZA
DANdreDEckicgV/S6tuae9fb3JthLcXrS1mwsL+bLClsDuT8qtfMLMKUb9rVRX8ImIvt1JZCfouH
bWkme6GItgNEXs8lEeOJIcxcBQDnFuiwOVXCWZ0eIRNlw5OlZl36HoDGhCTYqf05lvhJbGrNVvSU
IVH41QJdEXSg8NwK1+jT211h/sEW9Grhtn9LB/bErgcAYzqVAjjnM7SojtiwTDxNIIAc7+1woiut
vXuXOcl0p4CV7J988WaXyBF7iE7fAs05P9Lu8PoI4dWXfjEzv28jdAnMaV/fta/5jnWXfDO+06cj
7C+1f4Tic6vDOLPcYfexrtsuHuQEApDEfA3LR6LmbLZOO2RayqvBLR89zSNqHX+pgfnii0aRvhGp
EiTg8WYBLKG7cP7/qKqKa2GD4L/Sq+b9hNeToSrRplvCsxB1wD9b/30NUfi1Xo1YgMeBzSgBQw3i
I9Z8vFtl5/eChMt61oYnUFavhwvVp7wcgAquNflxOwOw54/UeMuf9Mqy8Fmt/rhYeMjXCO2UcI1K
4TGu8XpnDVHJmc4RoXnuSggafcuWkX4mRBhACF2plOdSqPU/DXaWdKxcLFU60xbKRsMy36pM1Rpq
+QjnCxaw745Sr/VK3576Lf6tAKhh3ppHtWj+DkERMavDSqlRgpBH3r8IIMl8m/5UZQR35oPoNJQI
JX/WD8G+U2L1WFnTuSnpga1ffThWpLYmri1EhWfGAdYpAieeE0S2RZsGE6vFm4om+Q8p19x/ZmHD
SCqTc9wJA4eszpiNYXNVhZKxmDRoAhXvxQZYof7SbgsFyNANiPZ5CViIAvqBZhYqRiMp+X8+hFSY
qbR3laZwIF0vwbdxv0B82/S+XjvyIKWM9kuSqz4Be5MIbMdGkiamUBpZeoCI2dVkxXNP08fmM7he
hDbcLaYa12nppd2JYMTF+G1YmSbVFWZlO4kYxtRj6aC0xwQghb9S98JL6wmrfH35sa6TSlud6WiD
QufN+w3I1QDw7CuWD0LOiukw1dbAb897DA1pIo+IafVUen+ti64kQEg73PzZlVyC0ASSZn35ZmsT
MY9HLJANS5cOXK11TR8TylESStz0ZyNl4EaKqpLBWeQCxmXsk54wzNUVDYTOubm4M9ZQLcb1nV6H
qIx1A9GuUzWmTWy/exhuo3yR5SFEcRcE3w3OyCVWb0eynNrLCVJjHVvnGLBkPO9lBFPWzFju17Hb
GRokkkKX3nsN107B30q/bHNLT77I6eZ9eC1f/ZzT8RNw0Btt7LNJxH+l1hqNqyN/exh5P5zQ3KjB
I2El8Ey1kUSgbbUaSg7FkxhGGYoHAmFm7cWeu8Qj+z0k0d2MDEHbACMJiuKtEw1TL+DQLQvMxspF
B4Hmf7Xrg4PZuyXLcjZ4ApAMJOvQHZ0T6mVZo6zLZdN2gJ+9WpHmAPskXznDQ+QRwjAnnBvsfdfm
65mxmRnjEUdVBHOj0XixD9Xh3ZVXDeN8SMSG8CrfOXzdt2s3ABXKFvPIs21s9JHPbQk7bsIvD2tv
w9C3Vvs/135O1XMOLMPY6MHNmz0qlaKbkKxJJjQxTNJD3wt6S5DoNjWfuPxdpX3xnFHG72njVZ1q
PpQvNbjgiQgWCTdn/B6f3hW/D0+v51CR/KHfjOFkRlriqVsdsSN/uxdgZy3FUq3+Jnz5JXiyXywT
d6ZSI0Y4xcoKciCJNkAsGqsmGuLDg1haHcTCbN3yiGZUP0usCw8SVMipS838WZf5aDwwZy08ozYx
vTGhC78ae96wTm8k5gaWzfluWCJnr8AoOzygme//bllrlAlsXM7248z7TZawRxjMxG7rrvucwOWX
jCSTQW3tg5hWsVNi5MERLIoCfu/eFrW7u5bhfCt3xkX9iUuWVW/+kHy58Ts7REbhqs3cARqZoXV/
jsCnAZSz5hl4a4FYQ8S2PIEMYHvuS36VCcf8ZwwKXlpozPi7KpQlnlHvu0F5RXQxkFsv4bw9sYCf
eIQL/QyE4Iw+PFLRO9jOTfgtsZJCW1i3vitojqic+1zbDAtE+Ixx1JLC+CXFEp8EoFFgDqsMb4ly
IMSB1GtnecpgC3LzjZjViz9WcSqdvwraT8vGFfECZwYrPRNxPOwoXNvpYZ0JkBiL6lFfDtk2LTzU
/sGCHNAc5uQVsbT3Vki0Yh7M8Of26ekua98Kb9MmewzdF82Kup7RGgN3sv9SklwDoIDiScX+zmwJ
JRgbFhqLg3xOlPt2aJYfrv159OKHNS6qp50nF2HsdJyCW2yOaPvlBjj/19qIi4Y2tMRPwkaLsahl
QHxBgxcOZvwTJYpCJ4zIBJlBeWEFnZaSGX9QOggqY7wkulRiItE/gHRLRkRvN1ZPKkgpncV59GY5
4X9h3xbTW+t5GxP7+PO1phH1xN/KDzgcYvRTRY6odZcIYL4rkMg4T4PgTWTT1jMnOjIIw9qxvbjo
1L5rRmgFcQ7zARt8e7fbjXyIQBim1FO0/0ZDrXgekheYAEwbWBHWBpPSJQ+PYW59sk4mNeJ6Lu67
oQ2/SEb/fVAZRH8s2V8JvO84YcKX4Ld9Zw8XteUgQQ2Xw5RfQQEUQQdLRZCwKqQ5xL6JIQt619XV
OObJap4nh8wHzjVQU4XGmPRwDyPjHeYBH5PnX7IVl8ePZKynv+FsxkJ3LkGIxRR58ntRHa5L0Gz6
rm2estC3j8YzDCcHi6MhWIp2Nw6RsZqru4UIsDEmuGGyranyqHUvJybXaqdoCqrpGQXzxZt4Zeys
+TcVMPH634BPeFdSXT+htnXAfMqCeJUPIWzIXYbFgNvEn1kBgPO4391L4Lej59QLCqc6D1IL4nHL
5xtUPFkSY56Cv7SC+gr4As89YP7EQFdm5MZOFFGjuaYe5uH3uIb0lGpI/WHdSAyTUF5WjtDlXfwd
wneqPiisTQm0VEGgYVm21YbBqfrnkhL75NHaLm7lPJVT66iCmqYi62t08U4Yq4NmjDTj56Q/eBJy
VIETp4kZP81QQMqV0W+Uff4mL7oP4AlkIFhMfaY79HEPH++C3Pb9oAuWbQAsifKkOylc9OgnIKP1
rAMhEd8Q4AsuenOi0PC/HNa0AI3QoY7/ENoqS9F9AP3rWxdRTXfUz6XkruxyDn7eROMDqgo9otYS
RciLIqSsrT+74sd+WauM44NPdln31o7bB1eUtvm1CtaG0IiynQh5j9a+fObq7iVgFgQMChHIKKBo
SwahufJo4Tvmih6YgK3IcdGcLP1kJSutxsdFFzPdyMDsYIwNNGJ9PLb47WKlW1FCknsJDZ13dK40
fSV7LVM+vJ1foZj5bfoo1ocROqCQWXuScwj8bIiiuEfSc09TDAc+tmo4WCk5bzXpw1mTM7IaO0bb
G5+tXqFptN45+tnghtG+WZm5LcHwye1xK8304Ytpl2dFfHOaXvWayiud48Qt6hwM2I7hWgnYkxs1
np6yTjs+cLYc3RLSPDveQCFRRxJW4+cLKCF4lg97Jrjq6zpCd6Vbt54Siao+XeGQ9lQfBsLQWf5g
XIbMC5FJ+vlESGp4n3+IAA3/C+RJlHTfbGba3EQ0pA0vj1RJDGyej4TppxZSxooKWiNwcIRRSfvF
ujdU1nuqOGfzUIeXlqxyri+MEQESIFUTtXvosvcIY9pcgyYmB5nwc3C2eVE7oTOHoMU8HWJnJ0zk
+SkvKdpBVRZiO1TdrJhU3AM41qHArfnZkoA8ry6YMWjpAqHIuBqL61DcwtcjtMGCbHlI1l1gxSrW
ncVcCm4MP+GI2xYMV0olYattY+Q5Dn0RU0JiN6MzdQ82Hhba4bsSzCMqxILxjDL1ICsIS8fRMpyr
b5m0mTLLaO2Rj29AYqEkAEYY/k0Yw8terUdiPL2GWuXdmU3o5VmrEbvyEj6Uhu8cMga+VzZVbmcq
H84k60GsnJfOOAc5nVWp9VfbqXNdqxlrhKNjKTG3DIh1ms5JshgWCyDjqbM/yN9/xyOVvxO/EBUH
81KH1JTUjdQ+UVrp2+PgBUNU/3nRwtE58I1S8bI6tkse3CLF9NzWoJtJ/7dH6XipXMgy40RdbPoF
bApekeEfNFaG93uWNWOCs8D0lDCirx+MonA8w17gm7mk0l0l/7mjUCkrqw5GtENDw2SwRGxV8SnW
mG+pcnv5uoKvf8Him8IeYeMAAhzPdIY83+/knp546XaiMm2vW6IMMmVIpnXdyurr1C7Wd6wngvy9
di80Lq6jo+IiY2s+AwHJoRE43rOb7Ov2a+o5m66jySCw6AMTR/Rhj2DL6MARUaeG/Ybzb5s0AHj9
Tk8r9Ss8aoGvUJ8wpnfFAPA9nehpgQu5grI8zCLGKZ//iE/Dryhf3KErhiA5mO4i1G5oPcxp3Wvy
1/qJ9LjI+5h/4YS5Kv0MgAMAdZq4y/eUqmbDyHXUcgaMwKJeyXqLpDOcTB6mYNuZY8A8rIDk4rXP
RVqRu9S5bM27H/SuCfY2moyVgHE+83kPF6xPOdvEnrQq+XHdZs1WF9+Olaqqor/L8bmMNIj2Tqjh
3QgcY61nSn/94CPZ0GMi+nn8nJKL0FVNwz4Yv/I30Y0j1F1feoIsSFXnytpY5DrqntK5oCL6X9d6
uetH4lUQDCa0V9L0ljwg8RpuM3QHb6hWvmsYZ7fK4DyqSfX4TDCPrl7gL263X13lpaTBM0mhsoNN
OrFpyHRNe7tCFLB4tPUAGZkEoVRErhWvUij33YFcVfIKckDP1Lw6EpWdcA+aoRns2MsXALnLrgp1
WcnUG+kJRKkkkLkPMm/unMN1zzWuCcAIgUmX+yRnJD0rGLCuyhhj7FuO/DJ5wxwJuzlYl1N+E2wW
+RenoxJSSoUlJAUcVvwnYwjlvlZt7DJoxdDrbfkoz8roGhDISGeUulYQaXLuXaYAYWclE67fvo4/
hWRLgGBHnfShrXluMi9ZC07zXPbnjukHnLABot/u67xTyjVwadhYPmfU9RJlpG4q1jVCBpvByuxl
aSXnEowhMjhAewm5SayOAFzVQZXaG24/AxBUmMf4CxPzFnVzlCkAtC6d4Zf5Fhj7A5H7VmNTWxLO
hXNh7isF+5xlLl/OQNBsboOolW9DByBNifTFEJYyVWxGkiVZANXBmFq/BXVW8N6rtqUtvhgrHuPP
bq8nVrp3udtviOK7CHJtJhML5EUoQ9byJmZBf6NR6ITOSMOJHesWpsgvTmualaFAyFj5aR4sVAOf
4yUb6VrBB5pqVX20exjoAVr8AvZIwYpju0go7zP4UeqI37Z0hj4ZGfYIHd+56Fv6N0tI9iqdXEop
JRUemCvFdpuDHX+A5tX6IMQWUHsak2lTNkWojUxb1kUo+Iu7lkhdCgm8sz2UXcqLrmwDST9Ojd15
z2xkZCtYJQUfVn+TBI3RV/F3qQpJVLWbEZU6n4UtkOXEcOX1MEZFJVncgZzcMtivxAVX/3X0+pKn
zUxGMAbFeGX8Qo/BV3kTde0JXGwvpmasoccaQAN+K1fyXhOKSzA8tIPFCI5Mi80tylsTPTXxi8Gq
gVrNB4SE9ks/2drFxkEoFxI3PGkyu0rZV5oxhe5D2f3hDMEbnxqAS+JmyVMNHBRP4C3e85ngfTSz
ZjTavLZzVrLVcUuffK0vRI5pRVs9uwAkg/6TCI9Teoz45gutLlOjSTfvGth8Fe/ctGh85I/wrB8S
U0b/cwhxFdnAiQ5egrtooqfkqOXNjk9rcuH6kIHolO0UqOFI+I+zIUGKvExfLfmHomekQdxeJPsq
oTe8GnHNo+Qcg+wHem3lvnY3xje14qqu2sYzvIaZToyJJdMGof2Cj3uy5qZTecDdBNi87O+qK/5z
kYddkeFwj2EIyesK2bHQa2oWHaDLz0xOzvy7ZFyKluK8IhUa/SXdNEhWV1G3BJH9kF6o9gaj6i0V
zUOvG/bpc7nRIV374NBEdcIEFPD+SfegH9qUxUtfTVpDa9AvhNQJGy7FZdjSwcE9DfiYnQDCz4tk
QNnAwwBUFAt/vsomGs7bMKnd44cXfd/wEpbTZm3HDRVbOLW4LDDvH/3FRlJBr2h9aH42vUdqXOtC
xet1t4bm7hzd0ZZnME+5KOGLQedhuP2ljbjhE/G1+UcZzgzYmR4wrzH+xHPOvz60/jqtx9KgrRKE
UJRGQJINT1WMoElGO+3AC0LqE3JZg7yRk1wvrTEQF6NKp0+bwQzvlQtE4GERDfGlCjXmQJMu83kc
2J3Cep82P+jHTxg23AwSpEy/ihAa3fzkhb8FSyNiprln9kXdemG9v96H/dWhgAlHo5TbRWs6t6sD
j0MZUdStLMV8DrojAiS34+cmuS9lGQGD01A/mlJkZjwPo0Zss3+pQf2lITGUTCdSqtyLeJwuo605
u40Sr81ExU+gFP4m1yE3mm6Ly5zNZ7oYmIggJbYzE6Iu1kb9i93y/f7Gymv4ja5MzRKVYtxJ/VAh
D/zIrlfGa2HIcbIknaGPJCfyPoZrE1QGRXOMNyH/nDSv7zz2lZXw/KigXfFf09x7NEvdRtFk3UF2
huwcvGcfQgWLKufRvV1/y8wD5KImQ7lRaV7zqleNr4xG0Gbeql7rFn2MJKbzmqa1mfwg9jDo52uP
SRi9B4MlZ0E0S3KBFMyYRplNkd/61vke7opcwKSTW72wFFMVV3IveykybsTEQkg0uVDNK8xPvkd1
ZSDduckPRaqlouu/0O8V7GNrpwddZx4+/KQ+BinyZXfKrCwx9viNXCFk5omd0UUDFW5jH15ZD6mJ
nIlUrmaCEgh0rOSW+aglrx3hV8sx0OkmV1gIJUvc60x8Vb9dsofcLxHI3jI+QZ8pjXy1M2+Qa6/b
VuhHfXW6s8Mmwy93///tRGoe1BaxEGDu1gzBd+/2ziVkBURFkTGIQHJkrjpIkLr25Rj9wDfAHxUa
AXb6Z5BIJ0koZAQsP+WOaG96lAl4yuNJpvtKTnBsjVD66L1/O8lr1V0s8xyoU0vzzkQs0OxvbSFX
nkDAcJg1CpZRBryhosGtLdjJjuEmOtvBeeWMhHFI2c2Fxch1AeCPoDxvuLfJo3OsSwQDt6Qx4FRC
XZbB+1wSgA1CX4L1sjlqvp9UHXgy+gt+xFyL0hbxUIHhEZiKn+7r8UXzlfEf+3nQXLEwUbYehUKH
JCvmXZ+aivyra1B230O4y5tZtqSvBw8OLO/IpTofH7pcqXu9GU9yen/62Ze5DJPrfQvuS6Q2Cwck
nC35lipTNwfJqw7nZERf9zTeT/1XcDRxHg5FozPwk8H0aNrh5kwMc8Sv0uuYONR+k/623kKnN+pP
UUT3L63qCy8pmd6UIGBFkXpVyktDWW/lrfbQdBfa7skoMizRHt4nQ9oJdmrwsJ/FI9OnPT2pta5x
tgODRjV5BW4MHQdA0lqP/IVAOrcK4osQa0/FF3+Tu83K29z8U+EzxK3rCIWXx2Mjxzo6ZCa4nWpA
8xriL7YNA8SkIOmDjCSoG/ABVx/4ZWSahxAMdWWkv8cznB70o9EHOvT3DIIHp+38RLSC7CslD0o1
+ZuIw1lSJd06s9zWqbySLyS6BByc21Qmme4fNOwlOTKKpipxoinz1cS9HiGI0YqTu3Tg2iF5n3hG
QiWQt6cwTQ6Lu2ObiDUxMoT3LWzUihtW9otIiJ7xuyJ/FmfvbzrM+Bh/IPo1kb5er7wdsBuMKx+V
xfA1+qtKxrhVEewiJaOdQPp0qoPsnWyCxbNtTZHkMBeEl907kgUGT2qhiyGqEzrp4zPvpuF/HIM5
1b1wRPWdUaITMaFyYh4GJGo+1qxZvyFm5QSRhHS2zj+O/d1IX9lxtcIId3jaI0YIXedUrUQAYnLv
9nU6CUILc1hsDvPHZ4tlsKGpYVwF0t07V2bfO0xE3golIvzKf0iPxFikMqBbENTbhdhvEetgh0TU
/n9w6ndc+MGRm9Xw35ai+WSULmVzuf1rpPkGtgfXFkm3ImfkYsFjN9z8eR5PQEqB+J6HbBoWjCqq
3fHc9MUy6Lj3iQ7prMpqo5eweMXXlk4Kw01kfdLe9J9laPauBVmjKDW2vGSe+k/69rjrZH8y9Znf
ZtWwrvIz5nLWmRAmXUkNIzLEVGBmaoGbRcliDdM3+Bfue+uQwNR9UP1kK7/G8t7HYVlxj3u8eqV6
GYEMK8TIsafPoxUE4zVwhcO9zWUlUNM+39SwmRq6Wq7iyiVV4/FRlAkPbVl5wG7RT+VaxL7H9sDc
bh4h+7ZPM8Qc7RXUPXDcFw1NNiJFGfYB1v9Z3itvoEewbRvUpLzkcMVGWecZIH7a4qUL0/pEYhK4
19PZilr/cO1I2a19XetgWmbt9yyFxS2fYIMTFb5AWPCCdXWAf3/cPvOuncB+87tsRr2gxJP7IL2d
KWRaATZK+6CQia4dR8Kqkcl2GbYIzlXgjqBIqy2vrX2UeabYEyOqeJPKDd371ckidsW3fBH9nQK9
Obviq0NXTfxHax+cj/FBP4hNkd3YyXapAmHrjFxYQkrlr5L/xi+xqhPZeubPgud08CFOL4hIDJ+P
GS3JltypVYHemFl8lhRwrt0vPXC1WLSzjvG+RK6enRNMWgDiZVHjmEDMGubuHg/fc/UYBAD5H9Lk
eYakud+SvzByOPFu/Qz37fziWMynZjsJA0ug0vpEme2TIQr/JbxNzVNsVlsuccn4AYefdkkmITLs
gg24i6sQCWOwGMxqhh2YbyazduZX42fve7naifwXEd9KiuBw/xEhRoub+L/+1R+WHFVkMkOuwdDO
TtO+33bsE4Zf6ePWYX/6B9Df8SwYexXGNHXbBu4j3d4O0HN3GdlAzgUIIZ7e7h8ltjfN9bFbBXsf
//rbkS77NNaJcRheyQivcww8Kj5wPJHhcqr/MzuIdeHOlRP+ENPGMCts9BsaCgsnNQqYOuys1Xn1
n5ppv5XA6DU6dDf1EbfTpHCaGS12N8Nq4DnknfBeMQcgkZhd5/0t3e/sKef8SxlptNfTju9fUbYS
X7CucEyk5dh0Qefw2weceYpGnabrYw39kI03ybmCnNvKCvlyecW4e8YV7TDjzxU0W60EwrDc/XTm
uhZ0JE2DXeJPSZxXGosXOJV3tTE4DEgrDobuAP09DsXXoEnL8pFH6HypqcBhCh5l6QPpCOtK1uN9
7u3x+cE6AQk0+hda2xy1yzXkOSdE1/ZxjByPgCBFp7ZrLQ9UZCJJuQNHTRkva9MHZe8nkzqGX9HH
XitMY64StO//HPv9U95Z0m/g8h4GqUPNSFDiELDNqrUPiNHsSKhypIcLWSojziFlDxPUBX+FF3J8
8zNTgkozSkSwYulxa6eR2SislksSna0L3w++0PuZ2m6OTLcIVvSLXpyoFmpXYt8uDeHmLm6fqgZQ
MVtgglq4WuA+HUigLGUbK7zO9jZel3ETaSJFSd9UWAazXzbPxv/UaWwJ/prSd+s+Ub4tkWcUetnb
H+rXQHQ7eYy7B6aS1DMgf38xLVpIFLwGs3/ttsWq2Np6OaFZRw/iUXWrdPOjbe8EH74rjAmujxY9
eYRKiySv7QPhJkff8JtVG2rItX09ntX1dMi2vGpwZPXe9U0nplgkkIaST912ckDSrON+cYXDZ5Nw
+o2TFiDrPz4PGn6bJrlonpR+saD6ZDZZb1TBLQhjZ65nK5KE95SAa2zpgsjtjZTbr4rZA/S/gnIh
e+ZHE0yaj0coDth3SPRy3p/sq2aLii0EELIhtfeQFFOBRvqHMcoThC1rv1aHuiP7+KXpcMbcjkLG
vcpm7UGOJiwU9PbeiSOE1Te+axg0xx/Hoy9toszgCdlNws7ZHuep27/k35N8k1xhL4INeKMg5tq0
KQrn/T/NmmOvKLy18tUPMnHDvALO7OAb6bnfGN7wNUs98QKNU/09YalqfmVnrUtQplpEhHRCiNiQ
3BmNp/AGP0z+onNjH/9EU4f5Ciqsqqk2onLQi3PbU9scCdV2UGyAV3czRLKM543PTm7szfnBupsN
ooxLPVZk+ZRpYRrM1TpO14I8WOw2CvvFN9rsWgTKcNOTe8wHgo8ZdwDOYnkuR81tNQqDWj3Ine70
3kijo2rHRkJvbCArjpCu2Yix4C3IrGpY/e1EGOcnJ3NPZKnVDidynL5MBQ4p9D/b/8YrLRNh7EKp
nh6oA5bLE3SmMliRHx6hTq3xHZGvD1YHjqTKbOF6PxPVhKd18Bba5G6bMSiKIQ4UTt+jn/5wE1vm
arJi0mpXDX+sr8dAaz4yZXR/pl2cziO+n29bXOeOD/qukiz/3PkJRCtLMj+a+CMP1G6nOno6s+yI
vHKHJK/VLu/ZMER8wIq67WHE9ZcmeYgT8ZAOFs5XEHgLFXeO0Ypbz619gXOScFhuG21PYGdIS+Pk
92S2HSN5EmtlmSECQlG5BvFepmFEs4rmfh9on8Hn4zWkknPM6G4Hm2wIX00qhDvUv5g0G963A93s
GH0SyrZZB+iOd0FP5h4+chpA4uO+H9tKRicO+bSrMe/63FWdy5JbBZyT1p4NmSdMzNAhbaGDp2BV
I+eFd1aPioNoxRXhU8wxc3sOQibqdwV8iiCIjC8VnxWQTpQ0TSLW7tFX8ZEbL5sls3VeFrhynAd9
TfKmejORna6XwMxp2VzYy4etiZ2IPAvIRNh0xBxCBGK+0oiYvU5OBtCxyG2bOBwszi1+skWMmaDO
xblp4wUQxEiX4Bt5EuMtDlep0xXsn33OE0RADFJhLrONBR0my6yds3dCi7ZbCD2pniSiQCOiT/fy
T39y82o55GdBt5Pd8S9zNGKOiGNXJ/sis9CUuOIE1Y3D1eRilWwA2azQGAUBrCIGfy3MWlDXUVxO
90WWlUyA1f3lK+I/5QrFMjOYSkD/nOfysmpy+BlUHMslDZ3sCh5qzyXmOdm0WhPzksJ+GtBK966g
ZIfOD3jM2/PzSuB65PB6R/xfYUhqxG+moOLJsgC1upkL1lh0d7NjBiSItL63I72Bn9wX2PvsjFf6
8/EigEbmfUSIj20+jYkud9/6FkFgvObooOk2G50eZmVAH5CU4OKcrE6nnT/JiXeZuIESxyofmvgK
UzFBzhTuOCv09POz9x+dJxF05TwGmCqP8KoC/TOgiQMxi+X3vmPH2xFBHTcteiv5etMN4tEPUDk9
fXf0OwsAHrjH9k4IeOPD+K6PVmArGGsGeRKyjnD+EEgYLZI7+g7EsVJrVmt25G2d1dLcAJvmXUj+
/4cb6F1ryNgivO+GSEcip6P+ko8Gw6cNDHczqZp4JfOy7QO02SsjBrfVBKgHyq2+7R79b81Pwt5d
XUZVyu19dN8CiaXnPJ2TgwDGdEtMmD84X/Otwg6XrCCz4Ii+k8n24JDza2RtKfTQMI6VghUCBF/l
Zg9MWnMlhVuQlzyZ0uw8p9Qaa8uOuCunCK/iKqc5gl0vl5XmvoUxaxr3qLzkzRq5CO1CUcZO13h1
7QcyInPZwZoRMfuw5NtQ/v6eHR97kNJBiS9QuIWxk65M4iqDIGBYsAeQ7IMyr0UMxUieWNk9fdnO
yrh/TpGoNvjHIRdTfSz9BFwMZxYMG5x0WRxX34mYpwsDwVc0u0Uq02sHf9YdMwdJpnb+ADcVQdVc
gh9al1GzDcDn2ZvRi69kaeRUUcmiIo21fDDy6xAQMcqXYI7B+nNXTENcuVjO2+MgwYFyMEbOQPgh
gf9p4KDIDwWCduUzdRGDfrnkF3OSgE5QsenJeg3UNyJdY4x5/Mo74NRKmn/ne55zg4406m3cX8q0
kLPXecQIOQj1+ItmEcDInm02E+dscHxYp1E9OzXuqDl/yB6zXGpFC+hlnoax//WpyHa9Q6ynTM4Z
AyIaraAHLmUZMhF9M2lO2o3w7Ixy7IqYFG0l5PXLJyJ4quwA02DYgWcBRAbY0FjLLuCkE7kZjZjr
rVdLHtY9fZihTkwKWwOD3NpE8bDxS7hC2IOi5oHYISfPSqpw1SUpm+gOGVxasKw1Olls7Wrk7y3P
o5oHm8h5LecTi4ISkt9JSj0hXc5JZFUFOQqs194IFKgblBx/x2AFApa1WTAOJmGW0/1c6OHuzQxF
yL6yC1HaUIdIOZDXeM8C37fUjwupdWMmRe4AIzBMgzJhA/9uA138fpKW1xiGwAHHukprsMCr4kQx
Qsm7MOeKmg2iKzvR8sqowboq9yrH/85srjZbmC3vULsG5SozpTpUAKSPkUDoOzn/rpYsAKvkaxSL
pWYgA+zS2QBzJl0fEMUo641xMs/0YuPs2PqTm8RULoz7jvbFf8CaVLRT72UkfWnGrfqR7QDWMjps
unMbjKRZQdz+zQ2tJTqkJc8SDeUkvXoiuYyhWFBRAEF0odpaTOJQi6CkZk2LRXAQbvAihAmvpOPm
K7rYAw1c1/eHNks3WeF+zQRJ6ISIiMldDt0vvJ4uymJnRxqhsOU6RpGHjsrXi9TbvfPm4U5TDZts
l1RtemGIVniiNrlPDvengdRiYqtMMezkPys6evXZARBUMKXC8EJNYKM4N1/M1kn0/awqnSiEAUGW
SaKKrBs8Y4TpEo9PHB923I8ue4XatIBu0pgzkZuW0nsqydL4OsqtUfBV8c5SpnzwzlYFPyr6c8kZ
ohT3Z0k8pzIxhHGVCpY84tUZoocMm4IlafuHMbwjDG98s9JRkY0D8vu6T6h+qYWKc9V46wR7Hvf0
TCh7sNQMeZA3NXgAakpO3H0uptrIKOH1qyZTu9WUOraUzfb1dfvAJExe9qBzutQTnleDkE8d8wgC
piR1MzoL0KA7y26mxbUG/JrYxtkIIAFDI5CWXuoluLtaMaSCU089/abmDVlsZjiFQHgGeKXgPyUN
n3rX7nh2ZXop8wH4iNHqsr2qoT3mqj5NiTkIllYEJT3mJA/PF09/NWC4XHT32L6ot3nHX1ybUEbC
6SnnJ31peAeckc5ZFUbulqCPnswqPgN4ASl3DmoL1YHIf11eyK34F0EW12dwP3SXxZjFpnLpOe6s
E0f9GFwutxngTK+88hr/DTpzrhzW3EAWm5Cx5p4JY3r+bq1JhBmmRDkmgDJXk41WraLrMtvu+VPO
2Pg76Fz3cfZb9U/6tDT8xYpXQbLtQ9xMe2LCMV1rdrMFLXcFq2fACfveJzBvPHcVTSpUI2NnpdME
zSAW5TGorbfG82lBpJF5USsZvktoSjKYyG6u0leBFRbQAH08lFqp4yQ/MQZcB7gYU8dUGFtqLW3y
Nu/A2F7prvKHjnzihflw3bv3Bq0+Empn81f+daXOCy673evC63oxrN09luASatjAx9W/+1KJppZc
PK0mebjTqgTrHcSwxasurZxbCCXaKWBCzkpPuKfqcsJg0l/DulDiAY1yTcJsT6WbFjSlKlyn55LF
ypP2xdIe+m5Lp7sbFZVvdVSeqU2zCzPnoh1C2/RBuzfsfua88j3tYgsfgFDrszCuXaVDBw5GoaoI
YVcp3kmpSH3SyC2tv0zUQpHxlovAndcdlFB1tJTrVSS+5kFY6vz8efagduDcpgOPWNtVqIa6L2ug
/4POaMwHCumOmrwfiONiEvCrixhUBhBRJUO85dEg9rX6vj3ZGOX5K9Y8VFtzMLHA/fGq5Q2Uki+f
dtF/PZZNOz3uw4Yrg1139zqG0vBzl62GSz2Go7JKGprlX8MrXgbb6Offrpto8Ah5yYnCbLieOR8A
RRQzEpbjzZmlKaWXOD+wK+AE9RLVRIqndMPfEyahAwt9QykBogW8xS7nWl1GVaKVpNU9UwdiZmVa
WU3HROgTFop3KMxAzGIfWpqSckdxsyjGRhwJ+CvmvkWMAuDNnbZ+67LyuMJ9aE+bU9RlIDk7/4WY
PvrM1iUjdX/9g10hkJYlpZCt4RL+8UZTk2RC/MeKWnlvJKgp/FmePYfh43Oydry8gTy5bFes6bwh
rleE5QkseN37+WKG0d+0nHRxddAA6DJryFOzYZMiDR9Ug/79GoCYC7HZGV9F23itzZsjHQVBREWG
4bnmn/l5UuhAPFVORsb/5D5VRk15RRzXeuJnrRmCVpWnx9jW+/MWKeldc+iZd+AJ6dI7mhNf6EM8
x2ldk6fYAFnweIPq23CnnYEa7xfFGK26B7WYeogB80R1sfNjRaktVbzfaJlcgI2nhwxV7xQ+EPpl
697/LhXNCUgOxv8U+qV4n8r0KGkZjBxVbdsQawax5QrWM6QSRy1D+SGolMZFlJjcSyX+hEDUsk58
Rwys9luKKcP7iphcxAnGhuQSbT3dGUfJWyzrqHBhJ679R7tnl66lt3YEyLe58/Mdd1z+UqeMTJn/
vEjaJpx65O7ZINg7ujx4vQJHprreWAMjhkBm++Y4hzGP6GzyNmPj7R41I13a6qExV1yoZz4/Bcsc
NFZS2oulszG28p7wthRvETZPFhOK0n2mxrhXvoELmVpHqpwgk5QRps9H8wtewPYozbXOPTai5pNy
6yqqhQJg0yqjHN0e8ff8TbYoXVp+DbGnRzjqO4jZd2xPPYLz1uXiM62tVelXQ944jpN+zbsxdV2p
5sNqv+NtUGqZIcbNJrsy6a+PJ1MyuWTRzGoUqRbVeO6MDMz0sQZBC+C9rgXxpRI4ftl+I8R2fkGQ
vqeUYK0oYF+iiCDeu7/w88Oa5Tffvt8qzw6hUr1BhvjlLZMP1UxQiuFwt3WkNXJH221VfRMT8Gzu
oEimQi2gomN0JroMataJBeMOWfrhDCcYi2sRoVfH3rMlhLuFpSf32O8Ie6oU4Pio2FRaiDDkvX0a
a0jCXDYJBa23LMpN05/u1cO6lVCmT+5AccWMtly+14dVS0j40t3a4bB+8D1lvp8djwktu1JU65G9
osHoOUgy+TvLnLZTib5UvlJyqJ/5I8VZSyXK+IaJaV4lnYiNq4YaFxfCuwJgSSUUZWTHtFT//ydh
8yvcFmfMiXifhaYIOzGz8FdF/S6WXJ9YeM1QGfzqz+taQDY0840IH+81KYaccjfIkWJZnIXvjI58
2gAkVVbsZgEq9QNF2os5Y/Kkeoo7LYqopIV6buh5nc39s5+OdM684ox/d/Av+wMgzVYT1GOWieVS
lnyrAne6dpXzR4ITZzXOHCsxFafkbhTsG7XCmPKKCxuZn9k0v0IsGCw1pCCDDx5a8kUtfrAjDrrG
WquPmObEwiIQcf23BX8pyg3IiIiIHurY0qRj2qaJQFpOWctFrd5G0xnqCkY8xfsbMZSgX2j/ivkr
xb/BK4ItVkfGpw7qGYTOkx9kqr5utRvIjHsyNuaNxqVm0DHVrSxJYYnivyuWb4yoZtzedCNFelJW
i5xQb33UjQ2GBz27YizgCGNb5x/ZsQObZCERtck8QWicSe4W9X02USdsh6t6bb8BImce56Mpei0S
wlLumGXXgzP/dBRWUxCxaJsVL4xoluYfPiP7rLwd1+zu1KUMyrT2sYXBAgIzlE0nALuL3gTVX+Nd
FtzzTw6D+4mHtoMXrZq6agySBLUsFDolywNmX6LsmhMaFVd83U4ZKiS6Ujo2kIFTY+2E+8rFEOoB
tNx17obvKR9REsd3Vp8/B/ULWWnZcwjfUZGXylG1YuO5UTik/wV8niZW/Pmelv/ENEpL7CKjUhwf
zmS0EBeEPUcZYFZcTkW4FC3Ro5jBROgfjcYd36ZUB8T1KsfMIG++NstGNecTymtFDXRWdtWHiIjq
fTkcpLAX8I12wwnDggWshMgTpIJoPYi7BURD341tN7yJUmMFIQTazyyms0DgU3r+dEVgZS7JlfwG
ObY32D4Raq/oQfhe/SSQv8QFckIofBno3B79EyYiThmtXwlsbYG00wqoOyNqG7Mc++tNRfXYaAny
fhOBNYFf19BtWZAAle188421EjNmORysKN2sQK1f0lHXbL4+Nyt9bnJKYWvo5Gp/fEaQOIxswm4P
kagIVrotYW/krrWLEFmdlB9ZOzrFqhd4NtXuEpMskk7IMY140gJDsUT4ItoPAcp83KpWZIM6K7sA
/koGAY8g6XNo8rTTFMN0fVKZ40bF0tOqQTkFgga369lipYiv/h4jdYirRh5sZ7s4cEKr2RLR/tz7
e4cMnrBxskM4GnJxccJ3rqEANPLnhrMhFcECnCF4Ykk+jcyxzlviYYkUx2bFY0+NN1I7cldp9FJq
6DW+3Ov0AQVqBLARczwq7aICXFonj1i6X7eOWOD/p3TAjUpa7lsx7/Uoc96HI+H3ZOVBirF6yoVc
ryrUjTnuEaof71zP2j07DeCdimOpOckJvPG5YGz8Fv/XOIDCuEZ/b36iEdnJuZMN7ReLCxftUyb9
F0TsB5TnO8/1/gjFz0jfQV8+xJDyOENZXp6HeJ98xLuZrlqC0LIhIDfCxav6aTYBBFVS9cfzeUIW
OESNDP17PmuSs01tazEZyh6TT+fi/A8PjDg1wAwAH4Cnv0GghB2ht8oH6ByDcWLturBZwAHRkt0m
mjaaBapGMH71OnyqTFlb5G1M+7IwvZIeh4IvzJU31sGTD1a/sozk7KaOYxpQBVEgK6PiWAJYsWGl
ob2ZvrtP8LBppnoomG0CHRxKU4HYN+JArOwy8MWeMZYXv3Suo0Y5Sj0dRq0/T+DtdIlvi+LqVbV4
iYZOJZx3vCmbGcMLlzxyuJq8on/Uu0uf1aIVD2kvzDi0kTkyeYRW5/4DgXQkxxcqHDJH7/bEjwtv
WwUeckXPWwjANj6V31/hM4pZn0NF5xdkYMO7cPWX4eVl1ih2aFOlz0MxZpqG7JtKRMnSZMQAR9Qp
Iaka5jYmpJtKGuVQiD8uy2xooBAHrlTuEDbw9arE1sUpMLG9fUL7pzVaqlSzK8C0jLSuwmVJ5+43
XrFKaxdPNiTUzVIkez7Lwo/8wyzWplcLlBTD+U+0/Z7kHKaxQvinOUf0vRJUORCnfUVv9KTBeYhg
5U+vF+JkRUEnKZbfjsguan3waIMOjiOapH6VJ7dgVRpfFNwZ3klUAZQe0lrSC4eII7Ux1ddfsGos
eTlEpWyM0nlI+iDNs3TDiEke2WTmV/VsoN3fGoRF2yDc6h+Z0L/IwWZQn6njD9jIccR4UyD/jn2E
nU08A1Jmq6v9BHp0H9wGPsAdi4Wrx92Tqziz7SoPAxbS5UnAPpauoaYuMnH1ZLpV05CnkKQpo/hX
HHA+hMsrAhwBwaNbERiEPJglpvXUmfHNqORMEQHQjMvUCxUv58T7RaRSWIcTRzMZEQc6NyX7YeMP
VCU5xw69QZHybtIt3th16/zfq7uDctboSON4G5S91FqiI3YFdj2jT3dJtQCUNJQjbVKlOyzChd40
qMg+6fgs07WE+6CNC6dEBQUTywX0E3xhUOh/9NUrxHd7ksRDIxpD8q5Im5Khh8SJQ8JLL2GPB39Z
OEGQsflxeQdKhCM0ZRaDRZIKSHvyS5T90uq0HGfU3nh6s8K5yMTsGqv9G4AJ/VlbtzFlZbUrz5xT
oSTwznm8gHzpfgkTkQ5548Eb3yrnr2Ct7rQjDQwsdao0OFM6k9gwu7OBMB7PqMJdLfV3M4enyeEH
6LMPl43oglnWgNUwbgP1CqiJb1IS5xPAFf4hm3C279FdVQlPZ47Yax6mWaU1DIG0ONgo42k3K9Yq
uFKqCK3oG1eKNxOQXMbX0etO/rVIMJhVnld/KH22pJmb5ty2Hv4cYwKHGt4+T1PEfVIgwE5m/C/F
7Tf33yfMltbF7G1vIeiGAh648pah2YjU/83NWNWTTGmQQK2oZD8gkRknKMzjSOpS8QgBjkao+zmm
knCFpU+NxjUilqQha9trpQSPXYWfdKU2ugks+z6Z5cPaismuTYt5PZCJOcojTerLvhjnQHKg+pex
9mxaHJTQw1lMUyq4Y13IcDLpfs6G6UC4r7C6NRqafaAr4/SX5NgjGyDlTpTiVehzAZ9TupTzLpY+
ezL5tEa9AYqq0ASROJk2EFU+2kcbHsoqGkjUOFk/3QQVsRRD+IT7f9xA9rU9t9u6D+Ug6jPgr4lZ
99gFL7PXTIrlUTbkXL1xAbIqREd410uS0AnQYc04J4ahdmpQ7p9Hl4ZaZtqkgdYVo+8//UiUv2KY
rLDkZbVxxBwbqHbsfjGA6zSkdJlpUqoG5J16P45BoDLRZ1ecKgL/3yxwDtpsyXpybtpqr/hnAQiQ
mjtrr2OgUCA/EBfcgMlQ74ZRGsb5ywvqBrglXThIKs2zP5L3kbLPGDu0o6fu4KmSi4bdikBDkm6p
l6YatCnu925v8dOxCeMm5z1kQIbtrVNowj8dhezmCuNjM0qzPJ8/qGPg10ZZUNt1efqcMeQnjtJp
fUTs65kZfjBaT1TDPEN87seabIcDhCOUhm8yqWibfJVO8lww9KO0kpJPffC/rwdjl+m4UoqZyRmt
pXFq1PMB8enmwNoZ73PeeWV1qIGW6FP2nQTye0TRWBw377KbdyGpRPGvsRL2KCf6kI8aJ3oJYUMX
qIf+Hx8J1nGi2Ew+4HIVxNIwNusHdiPw1lRqe85zH8romkEf3/i3VUCDoJ3OkBej2Bl4bYK2px75
t+rceJrUYlj1PS1awmH4h+8HGtXlvouBCAs7fmaxlq0jKxeuyP1COeSmYEpZzXKGdqJiBmON0sRY
QyuV65urEhRzlDwRv+pdh0ZdLph83besTV1YyppE2SWem+KCp+Prtf06Hv4/mEfYcQxjAafG8EcN
ixrcFRxsovyB6Bp0lUfQofIABFewau8Ynh5QvWxfKfYdPq/TrEfIkSLnowLdPgOxH90qVsDbVyrQ
bqTNA5JTWWtVfMnGxxngs2TTi42Mbv/h4fH7pdUktO/I4S7hCV3nRxeslFn+hh1nD1iV8mK/4jfL
s7tGENlZv2RdonK595e4fWbdG1O2odRifgL8sTEJgvRRHLMPITBRP13MMWTVsMNOn2ZUQTCDaiiB
DxPTpHPQItilDhWkj3rlfqT8Diwwla8CW1+LmJ+Gh3FEUZtuUe411ToiLsF6n5k13p01/9T4KuAR
ZSSnU7qLxGOkBheF0O9hfSBRuI7zUz0g347K71jmZ+1rebAijdiPkLAof3DXA8lIpZufFdlnOd11
yI2Cs33invUcaU8n3nVIMShM9ccoX67jXdRfq4BgGBVOgaf2yYAZkQbBRQRAk8lxOh4XcYESG8KW
0LXN0tCCu50OkvAd/7Th1Sd0pPdzlXWTAwa/qR74r5Sa1duBhU5/9OkcEnmKvaFydsLeyNKYH1CX
X7XHve+qL7Qmu4xNn0v+1YI=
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
