; ============================================================================
; Function: sub_803D1DE
; Address:  0x0803D1DE - 0x0803D34C (size=366 bytes, chunks=1)
; Callers (1):
;   <- 0x0803BD9E (sub_803BD58) [Code_Near_Jump]
; Callees (7):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
; ============================================================================

sub_803D1DE:
  ; XREF IN: 0x0803BD9E(Code_Near_Jump)
  0803D1DE  F0B5              PUSH    {R4-R7,LR}
  0803D1E0  87B0              SUB     SP, SP, #0x1C
  0803D1E2  0446              MOV     R4, R0
  0803D1E4  1746              MOV     R7, R2
  0803D1E6  0020              MOVS    R0, #0
  0803D1E8  ADF80800          STRH.W  R0, [SP,#0x30+var_28]
  0803D1EC  002C              CMP     R4, #0
  0803D1EE  18BF              IT NE
  0803D1F0  002F              CMPNE   R7, #0
  0803D1F2  00F0A980          BEQ.W   loc_803D348  ; XREF OUT: 0x0803D348:loc_803D348
  0803D1F6  2621              MOVS    R1, #0x26 ; '&'
  0803D1F8  2046              MOV     R0, R4
  0803D1FA  FDF747F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803D1FE  A078              LDRB    R0, [R4,#2]
  0803D200  821F              SUBS    R2, R0, #6
  0803D202  D2B2              UXTB    R2, R2
  0803D204  2B21              MOVS    R1, #0x2B ; '+'
  0803D206  2078              LDRB    R0, [R4]
  0803D208  801D              ADDS    R0, R0, #6
  0803D20A  C0B2              UXTB    R0, R0
  0803D20C  F1F74EFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803D210  A078              LDRB    R0, [R4,#2]
  0803D212  821F              SUBS    R2, R0, #6
  0803D214  D2B2              UXTB    R2, R2
  0803D216  4721              MOVS    R1, #0x47 ; 'G'
  0803D218  2078              LDRB    R0, [R4]
  0803D21A  801D              ADDS    R0, R0, #6
  0803D21C  C0B2              UXTB    R0, R0
  0803D21E  F1F745FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803D222  A078              LDRB    R0, [R4,#2]
  0803D224  821F              SUBS    R2, R0, #6
  0803D226  D2B2              UXTB    R2, R2
  0803D228  6321              MOVS    R1, #0x63 ; 'c'
  0803D22A  2078              LDRB    R0, [R4]
  0803D22C  801D              ADDS    R0, R0, #6
  0803D22E  C0B2              UXTB    R0, R0
  0803D230  F1F73CFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803D234  0025              MOVS    R5, #0
  0803D236  0F26              MOVS    R6, #0xF
loc_803D238:
  ; XREF IN: 0x0803D344(Code_Near_Jump)
  0803D238  6670              STRB    R6, [R4,#1]
  0803D23A  B879              LDRB    R0, [R7,#6]
  0803D23C  28BB              CBNZ    R0, loc_803D28A  ; XREF OUT: 0x0803D28A:loc_803D28A
  0803D23E  0022              MOVS    R2, #0
  0803D240  04A9              ADD     R1, SP, #0x30+var_20
  0803D242  03F030F9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803D246  0020              MOVS    R0, #0
  0803D248  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D24C  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  0803D250  07F20900          ADDW    R0, R7, #9
  0803D254  0590              STR     R0, [SP,#0x30+var_1C]
  0803D256  1021              MOVS    R1, #0x10
  0803D258  F2F766FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D25C  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D260  2078              LDRB    R0, [R4]
  0803D262  0A30              ADDS    R0, #0xA
  0803D264  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803D268  6078              LDRB    R0, [R4,#1]
  0803D26A  0930              ADDS    R0, #9
  0803D26C  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  0803D270  9620              MOVS    R0, #0x96
  0803D272  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  0803D276  0C20              MOVS    R0, #0xC
  0803D278  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  0803D27C  02A8              ADD     R0, SP, #0x30+var_28
  0803D27E  0190              STR     R0, [SP,#0x30+var_2C]
  0803D280  0DF10900          ADD.W   R0, SP, #0x30+var_28+1
  0803D284  0090              STR     R0, [SP,#0x30+var_30]
  0803D286  9623              MOVS    R3, #0x96
  0803D288  48E0              B       loc_803D31C  ; XREF OUT: 0x0803D31C:loc_803D31C
loc_803D28A:
  ; XREF IN: 0x0803D23C(Code_Near_Jump)
  0803D28A  0128              CMP     R0, #1
  0803D28C  55D1              BNE     loc_803D33A  ; XREF OUT: 0x0803D33A:loc_803D33A
  0803D28E  0020              MOVS    R0, #0
  0803D290  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D294  0720              MOVS    R0, #7
  0803D296  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D29A  0020              MOVS    R0, #0
  0803D29C  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  0803D2A0  07F20700          ADDW    R0, R7, #7
  0803D2A4  0590              STR     R0, [SP,#0x30+var_1C]
  0803D2A6  0221              MOVS    R1, #2
  0803D2A8  F2F73EFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D2AC  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D2B0  2078              LDRB    R0, [R4]
  0803D2B2  0A30              ADDS    R0, #0xA
  0803D2B4  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803D2B8  6078              LDRB    R0, [R4,#1]
  0803D2BA  0930              ADDS    R0, #9
  0803D2BC  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  0803D2C0  0C20              MOVS    R0, #0xC
  0803D2C2  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  0803D2C6  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  0803D2CA  0022              MOVS    R2, #0
  0803D2CC  04A9              ADD     R1, SP, #0x30+var_20
  0803D2CE  03A8              ADD     R0, SP, #0x30+var_24
  0803D2D0  FDF780F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803D2D4  0022              MOVS    R2, #0
  0803D2D6  04A9              ADD     R1, SP, #0x30+var_20
  0803D2D8  0020              MOVS    R0, #0
  0803D2DA  03F0E4F8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803D2DE  0020              MOVS    R0, #0
  0803D2E0  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D2E4  07F20900          ADDW    R0, R7, #9
  0803D2E8  0590              STR     R0, [SP,#0x30+var_1C]
  0803D2EA  1021              MOVS    R1, #0x10
  0803D2EC  F2F71CFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D2F0  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D2F4  2078              LDRB    R0, [R4]
  0803D2F6  1830              ADDS    R0, #0x18
  0803D2F8  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803D2FC  6078              LDRB    R0, [R4,#1]
  0803D2FE  0930              ADDS    R0, #9
  0803D300  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  0803D304  8A20              MOVS    R0, #0x8A
  0803D306  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  0803D30A  0C20              MOVS    R0, #0xC
  0803D30C  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  0803D310  02A8              ADD     R0, SP, #0x30+var_28
  0803D312  0190              STR     R0, [SP,#0x30+var_2C]
  0803D314  0DF10900          ADD.W   R0, SP, #0x30+var_28+1
  0803D318  0090              STR     R0, [SP,#0x30+var_30]
  0803D31A  8A23              MOVS    R3, #0x8A
loc_803D31C:
  ; XREF IN: 0x0803D288(Code_Near_Jump)
  0803D31C  04AA              ADD     R2, SP, #0x30+var_20
  0803D31E  E9B2              UXTB    R1, R5
  0803D320  0020              MOVS    R0, #0
  0803D322  01F0E7F8          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803D326  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  0803D32A  0090              STR     R0, [SP,#0x30+var_30]
  0803D32C  9DF80930          LDRB.W  R3, [SP,#0x30+var_28+1]
  0803D330  0022              MOVS    R2, #0
  0803D332  04A9              ADD     R1, SP, #0x30+var_20
  0803D334  03A8              ADD     R0, SP, #0x30+var_24
  0803D336  FDF792F9          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_803D33A:
  ; XREF IN: 0x0803D28C(Code_Near_Jump)
  0803D33A  6D1C              ADDS    R5, R5, #1
  0803D33C  1C36              ADDS    R6, #0x1C
  0803D33E  07F21307          ADDW    R7, R7, #0x13
  0803D342  042D              CMP     R5, #4
  0803D344  FFF678AF          BLT.W   loc_803D238  ; XREF OUT: 0x0803D238:loc_803D238
loc_803D348:
  ; XREF IN: 0x0803D1F2(Code_Near_Jump)
  0803D348  07B0              ADD     SP, SP, #0x1C
  0803D34A  F0BD              POP     {R4-R7,PC}
