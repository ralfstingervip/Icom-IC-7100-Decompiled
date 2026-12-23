; ============================================================================
; Function: sub_803D0CC
; Address:  0x0803D0CC - 0x0803D1DE (size=274 bytes, chunks=1)
; Callers (1):
;   <- 0x0803BD98 (sub_803BD58) [Code_Near_Jump]
; Callees (7):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
; ============================================================================

sub_803D0CC:
  ; XREF IN: 0x0803BD98(Code_Near_Jump)
  0803D0CC  F0B5              PUSH    {R4-R7,LR}
  0803D0CE  87B0              SUB     SP, SP, #0x1C
  0803D0D0  0446              MOV     R4, R0
  0803D0D2  1746              MOV     R7, R2
  0803D0D4  0020              MOVS    R0, #0
  0803D0D6  ADF80800          STRH.W  R0, [SP,#0x30+var_28]
  0803D0DA  002C              CMP     R4, #0
  0803D0DC  18BF              IT NE
  0803D0DE  002F              CMPNE   R7, #0
  0803D0E0  7BD0              BEQ     loc_803D1DA  ; XREF OUT: 0x0803D1DA:loc_803D1DA
  0803D0E2  2621              MOVS    R1, #0x26 ; '&'
  0803D0E4  2046              MOV     R0, R4
  0803D0E6  FDF7D1F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803D0EA  A078              LDRB    R0, [R4,#2]
  0803D0EC  821F              SUBS    R2, R0, #6
  0803D0EE  D2B2              UXTB    R2, R2
  0803D0F0  2B21              MOVS    R1, #0x2B ; '+'
  0803D0F2  2078              LDRB    R0, [R4]
  0803D0F4  801D              ADDS    R0, R0, #6
  0803D0F6  C0B2              UXTB    R0, R0
  0803D0F8  F1F7D8FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803D0FC  A078              LDRB    R0, [R4,#2]
  0803D0FE  821F              SUBS    R2, R0, #6
  0803D100  D2B2              UXTB    R2, R2
  0803D102  4721              MOVS    R1, #0x47 ; 'G'
  0803D104  2078              LDRB    R0, [R4]
  0803D106  801D              ADDS    R0, R0, #6
  0803D108  C0B2              UXTB    R0, R0
  0803D10A  F1F7CFFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803D10E  A078              LDRB    R0, [R4,#2]
  0803D110  821F              SUBS    R2, R0, #6
  0803D112  D2B2              UXTB    R2, R2
  0803D114  6321              MOVS    R1, #0x63 ; 'c'
  0803D116  2078              LDRB    R0, [R4]
  0803D118  801D              ADDS    R0, R0, #6
  0803D11A  C0B2              UXTB    R0, R0
  0803D11C  F1F7C6FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803D120  0025              MOVS    R5, #0
  0803D122  0F26              MOVS    R6, #0xF
loc_803D124:
  ; XREF IN: 0x0803D1D8(Code_Near_Jump)
  0803D124  6670              STRB    R6, [R4,#1]
  0803D126  0020              MOVS    R0, #0
  0803D128  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D12C  0720              MOVS    R0, #7
  0803D12E  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D132  0020              MOVS    R0, #0
  0803D134  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  0803D138  07F20600          ADDW    R0, R7, #6
  0803D13C  0590              STR     R0, [SP,#0x30+var_1C]
  0803D13E  0321              MOVS    R1, #3
  0803D140  F2F7F2FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D144  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D148  2078              LDRB    R0, [R4]
  0803D14A  0A30              ADDS    R0, #0xA
  0803D14C  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803D150  6078              LDRB    R0, [R4,#1]
  0803D152  0930              ADDS    R0, #9
  0803D154  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  0803D158  1220              MOVS    R0, #0x12
  0803D15A  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  0803D15E  0C20              MOVS    R0, #0xC
  0803D160  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  0803D164  0022              MOVS    R2, #0
  0803D166  04A9              ADD     R1, SP, #0x30+var_20
  0803D168  03A8              ADD     R0, SP, #0x30+var_24
  0803D16A  FDF733FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803D16E  0022              MOVS    R2, #0
  0803D170  04A9              ADD     R1, SP, #0x30+var_20
  0803D172  0020              MOVS    R0, #0
  0803D174  03F097F9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803D178  0020              MOVS    R0, #0
  0803D17A  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D17E  07F20900          ADDW    R0, R7, #9
  0803D182  0590              STR     R0, [SP,#0x30+var_1C]
  0803D184  1021              MOVS    R1, #0x10
  0803D186  F2F7CFFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D18A  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D18E  2078              LDRB    R0, [R4]
  0803D190  1E30              ADDS    R0, #0x1E
  0803D192  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803D196  6078              LDRB    R0, [R4,#1]
  0803D198  0930              ADDS    R0, #9
  0803D19A  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  0803D19E  8420              MOVS    R0, #0x84
  0803D1A0  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  0803D1A4  02A8              ADD     R0, SP, #0x30+var_28
  0803D1A6  0190              STR     R0, [SP,#0x30+var_2C]
  0803D1A8  0DF10900          ADD.W   R0, SP, #0x30+var_28+1
  0803D1AC  0090              STR     R0, [SP,#0x30+var_30]
  0803D1AE  8423              MOVS    R3, #0x84
  0803D1B0  04AA              ADD     R2, SP, #0x30+var_20
  0803D1B2  E9B2              UXTB    R1, R5
  0803D1B4  0020              MOVS    R0, #0
  0803D1B6  01F09DF9          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803D1BA  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  0803D1BE  0090              STR     R0, [SP,#0x30+var_30]
  0803D1C0  9DF80930          LDRB.W  R3, [SP,#0x30+var_28+1]
  0803D1C4  0022              MOVS    R2, #0
  0803D1C6  04A9              ADD     R1, SP, #0x30+var_20
  0803D1C8  03A8              ADD     R0, SP, #0x30+var_24
  0803D1CA  FDF748FA          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803D1CE  6D1C              ADDS    R5, R5, #1
  0803D1D0  1C36              ADDS    R6, #0x1C
  0803D1D2  07F21307          ADDW    R7, R7, #0x13
  0803D1D6  042D              CMP     R5, #4
  0803D1D8  A4DB              BLT     loc_803D124  ; XREF OUT: 0x0803D124:loc_803D124
loc_803D1DA:
  ; XREF IN: 0x0803D0E0(Code_Near_Jump)
  0803D1DA  07B0              ADD     SP, SP, #0x1C
  0803D1DC  F0BD              POP     {R4-R7,PC}
