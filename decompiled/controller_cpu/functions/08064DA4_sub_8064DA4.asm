; ============================================================================
; Function: sub_8064DA4
; Address:  0x08064DA4 - 0x08064E9C (size=248 bytes, chunks=1)
; Callers (2):
;   <- 0x08064CC8 (sub_8064C28) [Code_Near_Call]
;   <- 0x08065052 (sub_8064F6A) [Code_Near_Jump]
; Callees (7):
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x08065312 (sub_8065312) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x080310E4 (sub_80310E4) [Code_Near_Call]
;   -> 0x08065290 (sub_8065290) [Code_Near_Call]
;   -> 0x08065252 (sub_8065252) [Code_Near_Call]
;   -> 0x0806533C (sub_806533C) [Code_Near_Call]
; Strings referenced (1):
;   0x08065420: 'qa1!rb2'
; ============================================================================

sub_8064DA4:
  ; XREF IN: 0x08064CC8(Code_Near_Call)
  08064DA4  2DE9F04F          PUSH.W  {R4-R11,LR}
  08064DA8  85B0              SUB     SP, SP, #0x14
  08064DAA  DFF86486          LDR.W   R8, =byte_20001E24  ; XREF OUT: 0x08065410:off_8065410, 0x20001E24:byte_20001E24
  08064DAE  DFF86456          LDR.W   R5, =word_20001F10  ; XREF OUT: 0x08065414:off_8065414, 0x20001F10:word_20001F10
  08064DB2  0FF26C69          ADR.W   R9, unk_8065420  ; XREF OUT: 0x08065420:unk_8065420
  08064DB6  4FF0010A          MOV.W   R10, #1
  08064DBA  02AC              ADD     R4, SP, #0x38+var_30
  08064DBC  00AE              ADD     R6, SP, #0x38+var_38
  08064DBE  DFF84C76          LDR.W   R7, =byte_20001FBA  ; XREF OUT: 0x0806540C:off_806540C, 0x20001FBA:byte_20001FBA
  08064DC2  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064DC4  1C28              CMP     R0, #0x1C
  08064DC6  66D2              BCS     loc_8064E96  ; XREF OUT: 0x08064E96:loc_8064E96
loc_8064DC8:
  ; XREF IN: 0x08064E94(Code_Near_Jump)
  08064DC8  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064DCA  1128              CMP     R0, #0x11
  08064DCC  26D2              BCS     loc_8064E1C  ; XREF OUT: 0x08064E1C:loc_8064E1C
  08064DCE  0521              MOVS    R1, #5
  08064DD0  00A8              ADD     R0, SP, #0x38+var_38
  08064DD2  CBF739FC          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  08064DD6  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064DD8  10F80900          LDRB.W  R0, [R0,R9]
  08064DDC  00F00F01          AND.W   R1, R0, #0xF
  08064DE0  0009              LSRS    R0, R0, #4
  08064DE2  0AFA00F0          LSL.W   R0, R10, R0
  08064DE6  8855              STRB    R0, [R1,R6]
  08064DE8  0020              MOVS    R0, #0
  08064DEA  E870              STRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
loc_8064DEC:
  ; XREF IN: 0x08064E18(Code_Near_Jump)
  08064DEC  00F091FA          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  08064DF0  0522              MOVS    R2, #5
  08064DF2  08F10E01          ADD.W   R1, R8, #0xE
  08064DF6  02A8              ADD     R0, SP, #0x38+var_30
  08064DF8  CBF746FC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08064DFC  E078              LDRB    R0, [R4,#3]
  08064DFE  00F0F200          AND.W   R0, R0, #0xF2
  08064E02  E070              STRB    R0, [R4,#3]
  08064E04  0522              MOVS    R2, #5
  08064E06  00A9              ADD     R1, SP, #0x38+var_38
  08064E08  02A8              ADD     R0, SP, #0x38+var_30
  08064E0A  CCF76BF9          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  08064E0E  08B1              CBZ     R0, loc_8064E14  ; XREF OUT: 0x08064E14:loc_8064E14
  08064E10  0020              MOVS    R0, #0
  08064E12  E870              STRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
loc_8064E14:
  ; XREF IN: 0x08064E0E(Code_Near_Jump)
  08064E14  E878              LDRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  08064E16  0228              CMP     R0, #2
  08064E18  E8D3              BCC     loc_8064DEC  ; XREF OUT: 0x08064DEC:loc_8064DEC
  08064E1A  34E0              B       loc_8064E86  ; XREF OUT: 0x08064E86:loc_8064E86
loc_8064E1C:
  ; XREF IN: 0x08064DCC(Code_Near_Jump)
  08064E1C  1228              CMP     R0, #0x12
  08064E1E  0DD2              BCS     loc_8064E3C  ; XREF OUT: 0x08064E3C:loc_8064E3C
  08064E20  0020              MOVS    R0, #0
  08064E22  E870              STRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
loc_8064E24:
  ; XREF IN: 0x08064E38(Code_Near_Jump)
  08064E24  00F075FA          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  08064E28  98F81100          LDRB.W  R0, [R8,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  08064E2C  4007              LSLS    R0, R0, #0x1D
  08064E2E  5CBF              ITT PL
  08064E30  0020              MOVPL   R0, #0
  08064E32  E870              STRBPL  R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  08064E34  E878              LDRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  08064E36  0228              CMP     R0, #2
  08064E38  F4D3              BCC     loc_8064E24  ; XREF OUT: 0x08064E24:loc_8064E24
  08064E3A  24E0              B       loc_8064E86  ; XREF OUT: 0x08064E86:loc_8064E86
loc_8064E3C:
  ; XREF IN: 0x08064E1E(Code_Near_Jump)
  08064E3C  1428              CMP     R0, #0x14
  08064E3E  02D2              BCS     loc_8064E46  ; XREF OUT: 0x08064E46:loc_8064E46
  08064E40  00F026FA          BL      sub_8065290  ; XREF OUT: 0x08065290:sub_8065290
  08064E44  1FE0              B       loc_8064E86  ; XREF OUT: 0x08064E86:loc_8064E86
loc_8064E46:
  ; XREF IN: 0x08064E3E(Code_Near_Jump)
  08064E46  1828              CMP     R0, #0x18
  08064E48  19D2              BCS     loc_8064E7E  ; XREF OUT: 0x08064E7E:loc_8064E7E
  08064E4A  1438              SUBS    R0, #0x14
  08064E4C  00EBD070          ADD.W   R0, R0, R0,LSR#31
  08064E50  4010              ASRS    R0, R0, #1
  08064E52  0FF2E851          ADR.W   R1, unk_806543C  ; XREF OUT: 0x0806543C:unk_806543C
  08064E56  51F820B0          LDR.W   R11, [R1,R0,LSL#2]
loc_8064E5A:
  ; XREF IN: 0x08064E74(Code_Near_Jump), 0x08064E7A(Code_Near_Jump)
  08064E5A  00F05AFA          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  08064E5E  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064E60  1438              SUBS    R0, #0x14
  08064E62  9BF80010          LDRB.W  R1, [R11]
  08064E66  00EBD072          ADD.W   R2, R0, R0,LSR#31
  08064E6A  5210              ASRS    R2, R2, #1
  08064E6C  B0EB4200          SUBS.W  R0, R0, R2,LSL#1
  08064E70  02D1              BNE     loc_8064E78  ; XREF OUT: 0x08064E78:loc_8064E78
  08064E72  FD29              CMP     R1, #0xFD
  08064E74  F1D3              BCC     loc_8064E5A  ; XREF OUT: 0x08064E5A:loc_8064E5A
  08064E76  06E0              B       loc_8064E86  ; XREF OUT: 0x08064E86:loc_8064E86
loc_8064E78:
  ; XREF IN: 0x08064E70(Code_Near_Jump)
  08064E78  0329              CMP     R1, #3
  08064E7A  EED2              BCS     loc_8064E5A  ; XREF OUT: 0x08064E5A:loc_8064E5A
  08064E7C  03E0              B       loc_8064E86  ; XREF OUT: 0x08064E86:loc_8064E86
loc_8064E7E:
  ; XREF IN: 0x08064E48(Code_Near_Jump)
  08064E7E  1C28              CMP     R0, #0x1C
  08064E80  38BF              IT CC
  08064E82  00F0E6F9          BLCC    sub_8065252  ; XREF OUT: 0x08065252:sub_8065252
loc_8064E86:
  ; XREF IN: 0x08064E1A(Code_Near_Jump), 0x08064E3A(Code_Near_Jump), 0x08064E44(Code_Near_Jump), 0x08064E76(Code_Near_Jump), 0x08064E7C(Code_Near_Jump)
  08064E86  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064E88  401C              ADDS    R0, R0, #1
  08064E8A  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064E8C  00F056FA          BL      sub_806533C  ; XREF OUT: 0x0806533C:sub_806533C
  08064E90  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064E92  1C28              CMP     R0, #0x1C
  08064E94  98D3              BCC     loc_8064DC8  ; XREF OUT: 0x08064DC8:loc_8064DC8
loc_8064E96:
  ; XREF IN: 0x08064DC6(Code_Near_Jump), 0x08065052(Code_Near_Jump)
  08064E96  05B0              ADD     SP, SP, #0x14
  08064E98  BDE8F08F          POP.W   {R4-R11,PC}
