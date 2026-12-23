; ============================================================================
; Function: sub_80583D8
; Address:  0x080583D8 - 0x080585AC (size=468 bytes, chunks=1)
; Callees (5):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0805A2D6 (sub_805A084) [Code_Near_Jump]
; Strings referenced (1):
;   0x08058B60: 'RTTY'
; ============================================================================

sub_80583D8:
  ; XREF IN: 0x08040874(Data_Offset)
  080583D8  70B5              PUSH    {R4-R6,LR}
  080583DA  84B0              SUB     SP, SP, #0x10
  080583DC  0025              MOVS    R5, #0
  080583DE  8DF80050          STRB.W  R5, [SP,#0x20+var_20]
  080583E2  5820              MOVS    R0, #0x58 ; 'X'
  080583E4  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  080583E8  C820              MOVS    R0, #0xC8
  080583EA  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  080583EE  0820              MOVS    R0, #8
  080583F0  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  080583F4  0220              MOVS    R0, #2
  080583F6  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  080583FA  EA4C              LDR     R4, =unk_20001044  ; XREF OUT: 0x080587A4:off_80587A4, 0x20001044:unk_20001044
  080583FC  04F29E06          ADDW    R6, R4, #0x9E
  08058400  1421              MOVS    R1, #0x14
  08058402  3046              MOV     R0, R6
  08058404  D7F790FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058408  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805840C  0296              STR     R6, [SP,#0x20+var_18]
  0805840E  8DF80D50          STRB.W  R5, [SP,#0x20+var_13]
  08058412  8DF80E50          STRB.W  R5, [SP,#0x20+var_12]
  08058416  0023              MOVS    R3, #0
  08058418  0122              MOVS    R2, #1
  0805841A  01A9              ADD     R1, SP, #0x20+var_1C
  0805841C  00A8              ADD     R0, SP, #0x20+var_20
  0805841E  E2F760FA          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
  08058422  2B20              MOVS    R0, #0x2B ; '+'
  08058424  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08058428  6120              MOVS    R0, #0x61 ; 'a'
  0805842A  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805842E  2220              MOVS    R0, #0x22 ; '"'
  08058430  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08058434  8DF80350          STRB.W  R5, [SP,#0x20+var_1D]
  08058438  0220              MOVS    R0, #2
  0805843A  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805843E  04F2B206          ADDW    R6, R4, #0xB2
  08058442  0421              MOVS    R1, #4
  08058444  3046              MOV     R0, R6
  08058446  D7F76FFC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805844A  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805844E  0296              STR     R6, [SP,#0x20+var_18]
  08058450  0120              MOVS    R0, #1
  08058452  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  08058456  8DF80E50          STRB.W  R5, [SP,#0x20+var_12]
  0805845A  2A46              MOV     R2, R5
  0805845C  01A9              ADD     R1, SP, #0x20+var_1C
  0805845E  00A8              ADD     R0, SP, #0x20+var_20
  08058460  E2F7B8F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058464  5320              MOVS    R0, #0x53 ; 'S'
  08058466  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805846A  6120              MOVS    R0, #0x61 ; 'a'
  0805846C  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08058470  2220              MOVS    R0, #0x22 ; '"'
  08058472  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08058476  8DF80350          STRB.W  R5, [SP,#0x20+var_1D]
  0805847A  0220              MOVS    R0, #2
  0805847C  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08058480  04F2B606          ADDW    R6, R4, #0xB6
  08058484  0421              MOVS    R1, #4
  08058486  3046              MOV     R0, R6
  08058488  D7F74EFC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805848C  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08058490  0296              STR     R6, [SP,#0x20+var_18]
  08058492  0120              MOVS    R0, #1
  08058494  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  08058498  8DF80E50          STRB.W  R5, [SP,#0x20+var_12]
  0805849C  2A46              MOV     R2, R5
  0805849E  01A9              ADD     R1, SP, #0x20+var_1C
  080584A0  00A8              ADD     R0, SP, #0x20+var_20
  080584A2  E2F797F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080584A6  7B20              MOVS    R0, #0x7B ; '{'
  080584A8  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  080584AC  6120              MOVS    R0, #0x61 ; 'a'
  080584AE  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  080584B2  2220              MOVS    R0, #0x22 ; '"'
  080584B4  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  080584B8  8DF80350          STRB.W  R5, [SP,#0x20+var_1D]
  080584BC  0220              MOVS    R0, #2
  080584BE  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  080584C2  04F2BA06          ADDW    R6, R4, #0xBA
  080584C6  0421              MOVS    R1, #4
  080584C8  3046              MOV     R0, R6
  080584CA  D7F72DFC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080584CE  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  080584D2  0296              STR     R6, [SP,#0x20+var_18]
  080584D4  0120              MOVS    R0, #1
  080584D6  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  080584DA  8DF80E50          STRB.W  R5, [SP,#0x20+var_12]
  080584DE  2A46              MOV     R2, R5
  080584E0  01A9              ADD     R1, SP, #0x20+var_1C
  080584E2  00A8              ADD     R0, SP, #0x20+var_20
  080584E4  E2F776F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080584E8  94F8BE00          LDRB.W  R0, [R4,#(byte_20001102 - 0x20001044)]  ; XREF OUT: 0x20001102:byte_20001102
  080584EC  0128              CMP     R0, #1
  080584EE  04D0              BEQ     loc_80584FA  ; XREF OUT: 0x080584FA:loc_80584FA
  080584F0  0CD3              BCC     loc_805850C  ; XREF OUT: 0x0805850C:loc_805850C
  080584F2  0328              CMP     R0, #3
  080584F4  05D0              BEQ     loc_8058502  ; XREF OUT: 0x08058502:loc_8058502
  080584F6  02D3              BCC     loc_80584FE  ; XREF OUT: 0x080584FE:loc_80584FE
  080584F8  08E0              B       loc_805850C  ; XREF OUT: 0x0805850C:loc_805850C
loc_80584FA:
  ; XREF IN: 0x080584EE(Code_Near_Jump)
  080584FA  2B20              MOVS    R0, #0x2B ; '+'
  080584FC  02E0              B       loc_8058504  ; XREF OUT: 0x08058504:loc_8058504
loc_80584FE:
  ; XREF IN: 0x080584F6(Code_Near_Jump)
  080584FE  5320              MOVS    R0, #0x53 ; 'S'
  08058500  00E0              B       loc_8058504  ; XREF OUT: 0x08058504:loc_8058504
loc_8058502:
  ; XREF IN: 0x080584F4(Code_Near_Jump)
  08058502  7B20              MOVS    R0, #0x7B ; '{'
loc_8058504:
  ; XREF IN: 0x080584FC(Code_Near_Jump), 0x08058500(Code_Near_Jump)
  08058504  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08058508  2525              MOVS    R5, #0x25 ; '%'
  0805850A  01E0              B       loc_8058510  ; XREF OUT: 0x08058510:loc_8058510
loc_805850C:
  ; XREF IN: 0x080584F0(Code_Near_Jump), 0x080584F8(Code_Near_Jump)
  0805850C  8DF80050          STRB.W  R5, [SP,#0x20+var_20]
loc_8058510:
  ; XREF IN: 0x0805850A(Code_Near_Jump)
  08058510  6120              MOVS    R0, #0x61 ; 'a'
  08058512  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08058516  2220              MOVS    R0, #0x22 ; '"'
  08058518  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805851C  0A20              MOVS    R0, #0xA
  0805851E  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  08058522  2946              MOV     R1, R5
  08058524  00A8              ADD     R0, SP, #0x20+var_20
  08058526  E1F7B1FF          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805852A  94F8BF00          LDRB.W  R0, [R4,#(byte_20001103 - 0x20001044)]  ; XREF OUT: 0x20001103:byte_20001103
  0805852E  0628              CMP     R0, #6; switch 7 cases
  08058530  29D8              BHI     def_8058532; jumptable 08058532 default case  ; XREF OUT: 0x08058586:def_8058532
  08058532  DFE800F0          TBB.W   [PC,R0]; switch jump  ; XREF OUT: 0x0805853E:loc_805853E, 0x08058548:loc_8058548, 0x08058552:loc_8058552, 0x0805855C:loc_805855C
jpt_8058532:
  08058536  23                DCB 0x23; jump table for switch statement
  08058537  13                DCB 0x13
  08058538  18                DCB 0x18
  08058539  09                DCB 9
  0805853A  0E                DCB 0xE
  0805853B  1E                DCB 0x1E
  0805853C  04                DCB 4
  0805853D  00                ALIGN 2
loc_805853E:
  ; XREF IN: 0x08058532(Code_Near_Jump)
  0805853E  0320              MOVS    R0, #3; jumptable 08058532 case 6
  08058540  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08058544  91A0              ADR     R0, unk_805878C  ; XREF OUT: 0x0805878C:unk_805878C
  08058546  1DE0              B       loc_8058584  ; XREF OUT: 0x08058584:loc_8058584
loc_8058548:
  ; XREF IN: 0x08058532(Code_Near_Jump)
  08058548  0320              MOVS    R0, #3; jumptable 08058532 case 3
  0805854A  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805854E  90A0              ADR     R0, unk_8058790  ; XREF OUT: 0x08058790:unk_8058790
  08058550  18E0              B       loc_8058584  ; XREF OUT: 0x08058584:loc_8058584
loc_8058552:
  ; XREF IN: 0x08058532(Code_Near_Jump)
  08058552  0320              MOVS    R0, #3; jumptable 08058532 case 4
  08058554  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08058558  8EA0              ADR     R0, unk_8058794  ; XREF OUT: 0x08058794:unk_8058794
  0805855A  13E0              B       loc_8058584  ; XREF OUT: 0x08058584:loc_8058584
loc_805855C:
  ; XREF IN: 0x08058532(Code_Near_Jump)
  0805855C  0320              MOVS    R0, #3; jumptable 08058532 case 1
  0805855E  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08058562  8DA0              ADR     R0, unk_8058798  ; XREF OUT: 0x08058798:unk_8058798
  08058564  0EE0              B       loc_8058584  ; XREF OUT: 0x08058584:loc_8058584
loc_8058566:
  ; XREF IN: 0x08058532(Code_Near_Jump)
  08058566  0520              MOVS    R0, #5; jumptable 08058532 case 2
  08058568  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805856C  0FF2F050          ADR.W   R0, aRtty_0; "RTTY"  ; XREF OUT: 0x08058B60:aRtty_0
  08058570  08E0              B       loc_8058584  ; XREF OUT: 0x08058584:loc_8058584
loc_8058572:
  ; XREF IN: 0x08058532(Code_Near_Jump)
  08058572  0420              MOVS    R0, #4; jumptable 08058532 case 5
  08058574  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08058578  88A0              ADR     R0, unk_805879C  ; XREF OUT: 0x0805879C:unk_805879C
  0805857A  03E0              B       loc_8058584  ; XREF OUT: 0x08058584:loc_8058584
loc_805857C:
  ; XREF IN: 0x08058532(Code_Near_Jump)
  0805857C  0420              MOVS    R0, #4; jumptable 08058532 case 0
  0805857E  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08058582  87A0              ADR     R0, unk_80587A0  ; XREF OUT: 0x080587A0:unk_80587A0
loc_8058584:
  ; XREF IN: 0x08058546(Code_Near_Jump), 0x08058550(Code_Near_Jump), 0x0805855A(Code_Near_Jump), 0x08058564(Code_Near_Jump), 0x08058570(Code_Near_Jump), 0x0805857A(Code_Near_Jump)
  08058584  0290              STR     R0, [SP,#0x20+var_18]
def_8058532:
  ; XREF IN: 0x08058530(Code_Near_Jump)
  08058586  A220              MOVS    R0, #0xA2; jumptable 08058532 default case
  08058588  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805858C  5B20              MOVS    R0, #0x5B ; '['
  0805858E  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08058592  2420              MOVS    R0, #0x24 ; '$'
  08058594  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08058598  0220              MOVS    R0, #2
  0805859A  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805859E  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  080585A2  0020              MOVS    R0, #0
  080585A4  8DF80E00          STRB.W  R0, [SP,#0x20+var_12]
  080585A8  01F095BE          B.W     loc_805A2D6  ; XREF OUT: 0x0805A2D6:loc_805A2D6
