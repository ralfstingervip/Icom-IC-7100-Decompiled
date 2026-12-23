; ============================================================================
; Function: sub_802ED60
; Address:  0x0802ED60 - 0x0802EE3E (size=222 bytes, chunks=1)
; Callers (1):
;   <- 0x080582BC (sub_8058200) [Code_Near_Call]
; Callees (6):
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x080306A8 (sub_8030688) [Code_Near_Call]
;   -> 0x080306FE (sub_80306FE) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0802FFD2 (sub_802FFD2) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
; Strings referenced (3):
;   0x0802EE40: 'CW-R'
;   0x0802EE48: 'RTTY'
;   0x0802EE50: 'RTTY-R'
; ============================================================================

sub_802ED60:
  ; XREF IN: 0x080582BC(Code_Near_Call)
  0802ED60  F1B5              PUSH    {R0,R4-R7,LR}
  0802ED62  88B0              SUB     SP, SP, #0x20
  0802ED64  0C46              MOV     R4, R1
  0802ED66  1546              MOV     R5, R2
  0802ED68  DFF8E805          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x0802F354:off_802F354, 0x20001044:unk_20001044
  0802ED6C  90F8BB00          LDRB.W  R0, [R0,#(byte_200010FF - 0x20001044)]  ; XREF OUT: 0x200010FF:byte_200010FF
  0802ED70  C608              LSRS    R6, R0, #3
  0802ED72  8708              LSRS    R7, R0, #2
  0802ED74  1421              MOVS    R1, #0x14
  0802ED76  02A8              ADD     R0, SP, #0x38+var_30
  0802ED78  01F066FC          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  0802ED7C  761E              SUBS    R6, R6, #1; switch 10 cases
  0802ED7E  092E              CMP     R6, #9
  0802ED80  40D8              BHI     def_802ED82; jumptable 0802ED82 default case  ; XREF OUT: 0x0802EE04:def_802ED82
  0802ED82  DFE806F0          TBB.W   [PC,R6]; switch jump  ; XREF OUT: 0x0802ED90:loc_802ED90, 0x0802ED96:loc_802ED96, 0x0802EDA4:loc_802EDA4, 0x0802EDB2:loc_802EDB2
jpt_802ED82:
  0802ED86  08                DCB 8; jump table for switch statement
  0802ED87  0F                DCB 0xF
  0802ED88  29                DCB 0x29
  0802ED89  2C                DCB 0x2C
  0802ED8A  30                DCB 0x30
  0802ED8B  34                DCB 0x34
  0802ED8C  16                DCB 0x16
  0802ED8D  1B                DCB 0x1B
  0802ED8E  3B                DCB 0x3B
  0802ED8F  05                DCB 5
loc_802ED90:
  ; XREF IN: 0x0802ED82(Code_Near_Jump)
  0802ED90  0322              MOVS    R2, #3; jumptable 0802ED82 case 10
  0802ED92  6FA1              ADR     R1, unk_802EF50  ; XREF OUT: 0x0802EF50:unk_802EF50
  0802ED94  2EE0              B       loc_802EDF4  ; XREF OUT: 0x0802EDF4:loc_802EDF4
loc_802ED96:
  ; XREF IN: 0x0802ED82(Code_Near_Jump)
  0802ED96  6FA0              ADR     R0, dword_802EF54; jumptable 0802ED82 case 1  ; XREF OUT: 0x0802EF54:dword_802EF54
  0802ED98  F907              LSLS    R1, R7, #0x1F
  0802ED9A  02A9              ADD     R1, SP, #0x38+var_30
  0802ED9C  0268              LDR     R2, [R0]  ; XREF OUT: 0x0802EF54:dword_802EF54
  0802ED9E  0A60              STR     R2, [R1]
  0802EDA0  30D5              BPL     def_802ED82; jumptable 0802ED82 default case  ; XREF OUT: 0x0802EE04:def_802ED82
  0802EDA2  12E0              B       loc_802EDCA  ; XREF OUT: 0x0802EDCA:loc_802EDCA
loc_802EDA4:
  ; XREF IN: 0x0802ED82(Code_Near_Jump)
  0802EDA4  6CA0              ADR     R0, dword_802EF58; jumptable 0802ED82 case 2  ; XREF OUT: 0x0802EF58:dword_802EF58
  0802EDA6  F907              LSLS    R1, R7, #0x1F
  0802EDA8  02A9              ADD     R1, SP, #0x38+var_30
  0802EDAA  0268              LDR     R2, [R0]  ; XREF OUT: 0x0802EF58:dword_802EF58
  0802EDAC  0A60              STR     R2, [R1]
  0802EDAE  29D5              BPL     def_802ED82; jumptable 0802ED82 default case  ; XREF OUT: 0x0802EE04:def_802ED82
  0802EDB0  0BE0              B       loc_802EDCA  ; XREF OUT: 0x0802EDCA:loc_802EDCA
loc_802EDB2:
  ; XREF IN: 0x0802ED82(Code_Near_Jump)
  0802EDB2  6AA1              ADR     R1, unk_802EF5C; jumptable 0802ED82 case 7  ; XREF OUT: 0x0802EF5C:unk_802EF5C
  0802EDB4  F807              LSLS    R0, R7, #0x1F
  0802EDB6  04D4              BMI     loc_802EDC2  ; XREF OUT: 0x0802EDC2:loc_802EDC2
  0802EDB8  0322              MOVS    R2, #3
  0802EDBA  1BE0              B       loc_802EDF4  ; XREF OUT: 0x0802EDF4:loc_802EDF4
loc_802EDBC:
  ; XREF IN: 0x0802ED82(Code_Near_Jump)
  0802EDBC  68A1              ADR     R1, unk_802EF60; jumptable 0802ED82 case 8  ; XREF OUT: 0x0802EF60:unk_802EF60
  0802EDBE  F807              LSLS    R0, R7, #0x1F
  0802EDC0  08D5              BPL     loc_802EDD4  ; XREF OUT: 0x0802EDD4:loc_802EDD4
loc_802EDC2:
  ; XREF IN: 0x0802EDB6(Code_Near_Jump)
  0802EDC2  0322              MOVS    R2, #3
  0802EDC4  02A8              ADD     R0, SP, #0x38+var_30
  0802EDC6  01F06FFC          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
loc_802EDCA:
  ; XREF IN: 0x0802EDA2(Code_Near_Jump), 0x0802EDB0(Code_Near_Jump)
  0802EDCA  66A1              ADR     R1, unk_802EF64  ; XREF OUT: 0x0802EF64:unk_802EF64
  0802EDCC  02A8              ADD     R0, SP, #0x38+var_30
  0802EDCE  01F096FC          BL      sub_80306FE  ; XREF OUT: 0x080306FE:sub_80306FE
  0802EDD2  17E0              B       def_802ED82; jumptable 0802ED82 default case  ; XREF OUT: 0x0802EE04:def_802ED82
loc_802EDD4:
  ; XREF IN: 0x0802EDC0(Code_Near_Jump)
  0802EDD4  0322              MOVS    R2, #3
  0802EDD6  0DE0              B       loc_802EDF4  ; XREF OUT: 0x0802EDF4:loc_802EDF4
loc_802EDD8:
  ; XREF IN: 0x0802ED82(Code_Near_Jump)
  0802EDD8  0322              MOVS    R2, #3; jumptable 0802ED82 case 3
  0802EDDA  63A1              ADR     R1, unk_802EF68  ; XREF OUT: 0x0802EF68:unk_802EF68
  0802EDDC  0AE0              B       loc_802EDF4  ; XREF OUT: 0x0802EDF4:loc_802EDF4
loc_802EDDE:
  ; XREF IN: 0x0802ED82(Code_Near_Jump)
  0802EDDE  0522              MOVS    R2, #5; jumptable 0802ED82 case 4
  0802EDE0  0FF25C01          ADR.W   R1, aCwR_0; "CW-R"  ; XREF OUT: 0x0802EE40:aCwR_0
  0802EDE4  06E0              B       loc_802EDF4  ; XREF OUT: 0x0802EDF4:loc_802EDF4
loc_802EDE6:
  ; XREF IN: 0x0802ED82(Code_Near_Jump)
  0802EDE6  0522              MOVS    R2, #5; jumptable 0802ED82 case 5
  0802EDE8  0FF25C01          ADR.W   R1, aRtty_1; "RTTY"  ; XREF OUT: 0x0802EE48:aRtty_1
  0802EDEC  02E0              B       loc_802EDF4  ; XREF OUT: 0x0802EDF4:loc_802EDF4
loc_802EDEE:
  ; XREF IN: 0x0802ED82(Code_Near_Jump)
  0802EDEE  0722              MOVS    R2, #7; jumptable 0802ED82 case 6
  0802EDF0  0FF25C01          ADR.W   R1, aRttyR; "RTTY-R"  ; XREF OUT: 0x0802EE50:aRttyR
loc_802EDF4:
  ; XREF IN: 0x0802ED94(Code_Near_Jump), 0x0802EDBA(Code_Near_Jump), 0x0802EDD6(Code_Near_Jump), 0x0802EDDC(Code_Near_Jump), 0x0802EDE4(Code_Near_Jump), 0x0802EDEC(Code_Near_Jump)
  0802EDF4  02A8              ADD     R0, SP, #0x38+var_30
  0802EDF6  01F057FC          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
  0802EDFA  03E0              B       def_802ED82; jumptable 0802ED82 default case  ; XREF OUT: 0x0802EE04:def_802ED82
loc_802EDFC:
  ; XREF IN: 0x0802ED82(Code_Near_Jump)
  0802EDFC  DCA0              ADR     R0, dword_802F170; jumptable 0802ED82 case 9  ; XREF OUT: 0x0802F170:dword_802F170
  0802EDFE  02A9              ADD     R1, SP, #0x38+var_30
  0802EE00  0268              LDR     R2, [R0]  ; XREF OUT: 0x0802F170:dword_802F170
  0802EE02  0A60              STR     R2, [R1]
def_802ED82:
  ; XREF IN: 0x0802ED80(Code_Near_Jump), 0x0802EDA0(Code_Near_Jump), 0x0802EDAE(Code_Near_Jump), 0x0802EDD2(Code_Near_Jump), 0x0802EDFA(Code_Near_Jump)
  0802EE04  012D              CMP     R5, #1; jumptable 0802ED82 default case
  0802EE06  0ED1              BNE     loc_802EE26  ; XREF OUT: 0x0802EE26:loc_802EE26
  0802EE08  02A8              ADD     R0, SP, #0x38+var_30
  0802EE0A  01F087FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0802EE0E  0121              MOVS    R1, #1
  0802EE10  0191              STR     R1, [SP,#0x38+var_34]
  0802EE12  64B2              SXTB    R4, R4
  0802EE14  0094              STR     R4, [SP,#0x38+var_38]
  0802EE16  9DF82030          LDRB.W  R3, [SP,#0x38+var_18]
  0802EE1A  C2B2              UXTB    R2, R0
  0802EE1C  02A9              ADD     R1, SP, #0x38+var_30
  0802EE1E  0220              MOVS    R0, #2
  0802EE20  01F0D7F8          BL      sub_802FFD2  ; XREF OUT: 0x0802FFD2:sub_802FFD2
  0802EE24  09E0              B       loc_802EE3A  ; XREF OUT: 0x0802EE3A:loc_802EE3A
loc_802EE26:
  ; XREF IN: 0x0802EE06(Code_Near_Jump)
  0802EE26  0120              MOVS    R0, #1
  0802EE28  0190              STR     R0, [SP,#0x38+var_34]
  0802EE2A  64B2              SXTB    R4, R4
  0802EE2C  0094              STR     R4, [SP,#0x38+var_38]
  0802EE2E  08AB              ADD     R3, SP, #0x38+var_18
  0802EE30  1422              MOVS    R2, #0x14
  0802EE32  02A9              ADD     R1, SP, #0x38+var_30
  0802EE34  0220              MOVS    R0, #2
  0802EE36  D5F7B3FE          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
loc_802EE3A:
  ; XREF IN: 0x0802EE24(Code_Near_Jump)
  0802EE3A  09B0              ADD     SP, SP, #0x24 ; '$'
  0802EE3C  F0BD              POP     {R4-R7,PC}
