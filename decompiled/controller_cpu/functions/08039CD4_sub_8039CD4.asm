; ============================================================================
; Function: sub_8039CD4
; Address:  0x08039CD4 - 0x08039EA2 (size=462 bytes, chunks=1)
; Callees (3):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
; Strings referenced (2):
;   0x0803A460: 'RF Power'
;   0x0803A478: 'Auto Power OFF'
; ============================================================================

sub_8039CD4:
  ; XREF IN: 0x08040824(Data_Offset)
  08039CD4  10B5              PUSH    {R4,LR}
  08039CD6  86B0              SUB     SP, SP, #0x18
  08039CD8  04AA              ADD     R2, SP, #0x20+var_10
  08039CDA  0021              MOVS    R1, #0
  08039CDC  0020              MOVS    R0, #0
  08039CDE  06F0E2FB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08039CE2  0020              MOVS    R0, #0
  08039CE4  8DF80E00          STRB.W  R0, [SP,#0x20+var_12]
  08039CE8  6E4C              LDR     R4, =unk_20001044  ; XREF OUT: 0x08039EA4:off_8039EA4, 0x20001044:unk_20001044
  08039CEA  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08039CEE  0128              CMP     R0, #1
  08039CF0  02D0              BEQ     loc_8039CF8  ; XREF OUT: 0x08039CF8:loc_8039CF8
  08039CF2  0228              CMP     R0, #2
  08039CF4  05D0              BEQ     loc_8039D02  ; XREF OUT: 0x08039D02:loc_8039D02
  08039CF6  0AE0              B       loc_8039D0E  ; XREF OUT: 0x08039D0E:loc_8039D0E
loc_8039CF8:
  ; XREF IN: 0x08039CF0(Code_Near_Jump)
  08039CF8  0320              MOVS    R0, #3
  08039CFA  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08039CFE  6BA0              ADR     R0, sub_8039EAC  ; XREF OUT: 0x08039EAC:sub_8039EAC
  08039D00  14E0              B       loc_8039D2C  ; XREF OUT: 0x08039D2C:loc_8039D2C
loc_8039D02:
  ; XREF IN: 0x08039CF4(Code_Near_Jump)
  08039D02  0820              MOVS    R0, #8
  08039D04  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08039D08  0FF25470          ADR.W   R0, aRfPower; "RF Power"  ; XREF OUT: 0x0803A460:aRfPower
  08039D0C  0EE0              B       loc_8039D2C  ; XREF OUT: 0x08039D2C:loc_8039D2C
loc_8039D0E:
  ; XREF IN: 0x08039CF6(Code_Near_Jump)
  08039D0E  9DF81000          LDRB.W  R0, [SP,#0x20+var_10]
  08039D12  0128              CMP     R0, #1
  08039D14  02BF              ITTT EQ
  08039D16  0920              MOVEQ   R0, #9
  08039D18  8DF80C00          STRBEQ.W R0, [SP,#0x20+var_14]
  08039D1C  0FF24C70          ADREQ.W R0, unk_803A46C  ; XREF OUT: 0x0803A46C:unk_803A46C
  08039D20  04D0              BEQ     loc_8039D2C  ; XREF OUT: 0x08039D2C:loc_8039D2C
  08039D22  0E20              MOVS    R0, #0xE
  08039D24  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08039D28  0FF24C70          ADR.W   R0, aAutoPowerOff; "Auto Power OFF"  ; XREF OUT: 0x0803A478:aAutoPowerOff
loc_8039D2C:
  ; XREF IN: 0x08039D00(Code_Near_Jump), 0x08039D0C(Code_Near_Jump), 0x08039D20(Code_Near_Jump)
  08039D2C  0290              STR     R0, [SP,#0x20+var_18]
  08039D2E  0020              MOVS    R0, #0
  08039D30  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08039D34  2920              MOVS    R0, #0x29 ; ')'
  08039D36  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08039D3A  C820              MOVS    R0, #0xC8
  08039D3C  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08039D40  0120              MOVS    R0, #1
  08039D42  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  08039D46  0420              MOVS    R0, #4
  08039D48  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08039D4C  0022              MOVS    R2, #0
  08039D4E  01A9              ADD     R1, SP, #0x20+var_1C
  08039D50  00A8              ADD     R0, SP, #0x20+var_20
  08039D52  00F03FFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08039D56  0020              MOVS    R0, #0
  08039D58  8DF80E00          STRB.W  R0, [SP,#0x20+var_12]
  08039D5C  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08039D60  0128              CMP     R0, #1
  08039D62  02D0              BEQ     loc_8039D6A  ; XREF OUT: 0x08039D6A:loc_8039D6A
  08039D64  0228              CMP     R0, #2
  08039D66  1AD0              BEQ     loc_8039D9E  ; XREF OUT: 0x08039D9E:loc_8039D9E
  08039D68  33E0              B       loc_8039DD2  ; XREF OUT: 0x08039DD2:loc_8039DD2
loc_8039D6A:
  ; XREF IN: 0x08039D62(Code_Near_Jump)
  08039D6A  0020              MOVS    R0, #0
  08039D6C  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08039D70  4420              MOVS    R0, #0x44 ; 'D'
  08039D72  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08039D76  C820              MOVS    R0, #0xC8
  08039D78  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08039D7C  0120              MOVS    R0, #1
  08039D7E  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  08039D82  0420              MOVS    R0, #4
  08039D84  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08039D88  0721              MOVS    R1, #7
  08039D8A  04F12800          ADD.W   R0, R4, #0x28 ; '('
  08039D8E  F5F7CBFF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08039D92  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08039D96  04F22800          ADDW    R0, R4, #0x28 ; '('
  08039D9A  0290              STR     R0, [SP,#0x20+var_18]
  08039D9C  7AE0              B       loc_8039E94  ; XREF OUT: 0x08039E94:loc_8039E94
loc_8039D9E:
  ; XREF IN: 0x08039D66(Code_Near_Jump)
  08039D9E  0020              MOVS    R0, #0
  08039DA0  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08039DA4  4420              MOVS    R0, #0x44 ; 'D'
  08039DA6  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08039DAA  C820              MOVS    R0, #0xC8
  08039DAC  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08039DB0  0120              MOVS    R0, #1
  08039DB2  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  08039DB6  0420              MOVS    R0, #4
  08039DB8  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08039DBC  0421              MOVS    R1, #4
  08039DBE  04F12800          ADD.W   R0, R4, #0x28 ; '('
  08039DC2  F5F7B1FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08039DC6  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08039DCA  04F22800          ADDW    R0, R4, #0x28 ; '('
  08039DCE  0290              STR     R0, [SP,#0x20+var_18]
  08039DD0  60E0              B       loc_8039E94  ; XREF OUT: 0x08039E94:loc_8039E94
loc_8039DD2:
  ; XREF IN: 0x08039D68(Code_Near_Jump)
  08039DD2  9DF81000          LDRB.W  R0, [SP,#0x20+var_10]
  08039DD6  0128              CMP     R0, #1
  08039DD8  0CBF              ITE EQ
  08039DDA  4E20              MOVEQ   R0, #0x4E ; 'N'
  08039DDC  4620              MOVNE   R0, #0x46 ; 'F'
  08039DDE  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08039DE2  4420              MOVS    R0, #0x44 ; 'D'
  08039DE4  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08039DE8  1B20              MOVS    R0, #0x1B
  08039DEA  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08039DEE  0220              MOVS    R0, #2
  08039DF0  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  08039DF4  0420              MOVS    R0, #4
  08039DF6  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08039DFA  94F82800          LDRB.W  R0, [R4,#(byte_2000106C - 0x20001044)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08039DFE  0128              CMP     R0, #1
  08039E00  06D0              BEQ     loc_8039E10  ; XREF OUT: 0x08039E10:loc_8039E10
  08039E02  1ED3              BCC     loc_8039E42  ; XREF OUT: 0x08039E42:loc_8039E42
  08039E04  0328              CMP     R0, #3
  08039E06  0DD0              BEQ     loc_8039E24  ; XREF OUT: 0x08039E24:loc_8039E24
  08039E08  07D3              BCC     loc_8039E1A  ; XREF OUT: 0x08039E1A:loc_8039E1A
  08039E0A  0428              CMP     R0, #4
  08039E0C  0FD0              BEQ     loc_8039E2E  ; XREF OUT: 0x08039E2E:loc_8039E2E
  08039E0E  18E0              B       loc_8039E42  ; XREF OUT: 0x08039E42:loc_8039E42
loc_8039E10:
  ; XREF IN: 0x08039E00(Code_Near_Jump)
  08039E10  0220              MOVS    R0, #2
  08039E12  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08039E16  BDA0              ADR     R0, unk_803A10C  ; XREF OUT: 0x0803A10C:unk_803A10C
  08039E18  0DE0              B       loc_8039E36  ; XREF OUT: 0x08039E36:loc_8039E36
loc_8039E1A:
  ; XREF IN: 0x08039E08(Code_Near_Jump)
  08039E1A  0220              MOVS    R0, #2
  08039E1C  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08039E20  BBA0              ADR     R0, unk_803A110  ; XREF OUT: 0x0803A110:unk_803A110
  08039E22  08E0              B       loc_8039E36  ; XREF OUT: 0x08039E36:loc_8039E36
loc_8039E24:
  ; XREF IN: 0x08039E06(Code_Near_Jump)
  08039E24  0220              MOVS    R0, #2
  08039E26  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08039E2A  BAA0              ADR     R0, unk_803A114  ; XREF OUT: 0x0803A114:unk_803A114
  08039E2C  03E0              B       loc_8039E36  ; XREF OUT: 0x08039E36:loc_8039E36
loc_8039E2E:
  ; XREF IN: 0x08039E0C(Code_Near_Jump)
  08039E2E  0320              MOVS    R0, #3
  08039E30  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08039E34  B8A0              ADR     R0, unk_803A118  ; XREF OUT: 0x0803A118:unk_803A118
loc_8039E36:
  ; XREF IN: 0x08039E18(Code_Near_Jump), 0x08039E22(Code_Near_Jump), 0x08039E2C(Code_Near_Jump)
  08039E36  0290              STR     R0, [SP,#0x20+var_18]
  08039E38  0022              MOVS    R2, #0
  08039E3A  01A9              ADD     R1, SP, #0x20+var_1C
  08039E3C  00A8              ADD     R0, SP, #0x20+var_20
  08039E3E  00F0C9FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8039E42:
  ; XREF IN: 0x08039E02(Code_Near_Jump), 0x08039E0E(Code_Near_Jump)
  08039E42  0020              MOVS    R0, #0
  08039E44  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  08039E48  9DF81000          LDRB.W  R0, [SP,#0x20+var_10]
  08039E4C  0128              CMP     R0, #1
  08039E4E  10D1              BNE     loc_8039E72  ; XREF OUT: 0x08039E72:loc_8039E72
  08039E50  6920              MOVS    R0, #0x69 ; 'i'
  08039E52  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08039E56  4720              MOVS    R0, #0x47 ; 'G'
  08039E58  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08039E5C  0C20              MOVS    R0, #0xC
  08039E5E  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08039E62  0720              MOVS    R0, #7
  08039E64  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08039E68  0220              MOVS    R0, #2
  08039E6A  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08039E6E  ADA0              ADR     R0, unk_803A124  ; XREF OUT: 0x0803A124:unk_803A124
  08039E70  0FE0              B       loc_8039E92  ; XREF OUT: 0x08039E92:loc_8039E92
loc_8039E72:
  ; XREF IN: 0x08039E4E(Code_Near_Jump)
  08039E72  6120              MOVS    R0, #0x61 ; 'a'
  08039E74  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08039E78  4420              MOVS    R0, #0x44 ; 'D'
  08039E7A  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08039E7E  1C20              MOVS    R0, #0x1C
  08039E80  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08039E84  0420              MOVS    R0, #4
  08039E86  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08039E8A  0320              MOVS    R0, #3
  08039E8C  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08039E90  A5A0              ADR     R0, sub_803A128  ; XREF OUT: 0x0803A128:sub_803A128
loc_8039E92:
  ; XREF IN: 0x08039E70(Code_Near_Jump)
  08039E92  0290              STR     R0, [SP,#0x20+var_18]
loc_8039E94:
  ; XREF IN: 0x08039D9C(Code_Near_Jump), 0x08039DD0(Code_Near_Jump)
  08039E94  0022              MOVS    R2, #0
  08039E96  01A9              ADD     R1, SP, #0x20+var_1C
  08039E98  00A8              ADD     R0, SP, #0x20+var_20
  08039E9A  00F09BFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08039E9E  06B0              ADD     SP, SP, #0x18
  08039EA0  10BD              POP     {R4,PC}
