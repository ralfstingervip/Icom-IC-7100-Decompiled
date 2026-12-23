; ============================================================================
; Function: sub_803AC68
; Address:  0x0803AC68 - 0x0803ADA8 (size=320 bytes, chunks=1)
; Callers (1):
;   <- 0x08033A32 (sub_8033990) [Code_Near_Call]
; Callees (3):
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
; ============================================================================

sub_803AC68:
  ; XREF IN: 0x08033A32(Code_Near_Call)
  0803AC68  2DE9F043          PUSH.W  {R4-R9,LR}
  0803AC6C  9BB0              SUB     SP, SP, #0x6C
  0803AC6E  0446              MOV     R4, R0
  0803AC70  0D46              MOV     R5, R1
  0803AC72  002C              CMP     R4, #0
  0803AC74  18BF              IT NE
  0803AC76  002D              CMPNE   R5, #0
  0803AC78  00F09380          BEQ.W   loc_803ADA2  ; XREF OUT: 0x0803ADA2:loc_803ADA2
  0803AC7C  95F90200          LDRSB.W R0, [R5,#2]
  0803AC80  95F90110          LDRSB.W R1, [R5,#1]
  0803AC84  401A              SUBS    R0, R0, R1
  0803AC86  48BF              IT MI
  0803AC88  4042              NEGMI   R0, R0
  0803AC8A  A178              LDRB    R1, [R4,#2]
  0803AC8C  401C              ADDS    R0, R0, #1
  0803AC8E  8142              CMP     R1, R0
  0803AC90  C0F28780          BLT.W   loc_803ADA2  ; XREF OUT: 0x0803ADA2:loc_803ADA2
  0803AC94  0020              MOVS    R0, #0
  0803AC96  6070              STRB    R0, [R4,#1]
  0803AC98  95F90100          LDRSB.W R0, [R5,#1]
  0803AC9C  6FF00D01          MOV     R1, #0xFFFFFFF2
  0803ACA0  8842              CMP     R0, R1
  0803ACA2  B8BF              IT LT
  0803ACA4  6970              STRBLT  R1, [R5,#1]
  0803ACA6  03DB              BLT     loc_803ACB0  ; XREF OUT: 0x0803ACB0:loc_803ACB0
  0803ACA8  0F28              CMP     R0, #0xF
  0803ACAA  A4BF              ITT GE
  0803ACAC  0E20              MOVGE   R0, #0xE
  0803ACAE  6870              STRBGE  R0, [R5,#1]
loc_803ACB0:
  ; XREF IN: 0x0803ACA6(Code_Near_Jump)
  0803ACB0  95F90200          LDRSB.W R0, [R5,#2]
  0803ACB4  8842              CMP     R0, R1
  0803ACB6  B8BF              IT LT
  0803ACB8  A970              STRBLT  R1, [R5,#2]
  0803ACBA  03DB              BLT     loc_803ACC4  ; XREF OUT: 0x0803ACC4:loc_803ACC4
  0803ACBC  0F28              CMP     R0, #0xF
  0803ACBE  A4BF              ITT GE
  0803ACC0  0E20              MOVGE   R0, #0xE
  0803ACC2  A870              STRBGE  R0, [R5,#2]
loc_803ACC4:
  ; XREF IN: 0x0803ACBA(Code_Near_Jump)
  0803ACC4  95F90200          LDRSB.W R0, [R5,#2]
  0803ACC8  95F90110          LDRSB.W R1, [R5,#1]
  0803ACCC  401A              SUBS    R0, R0, R1
  0803ACCE  48BF              IT MI
  0803ACD0  401E              SUBMI   R0, R0, #1
  0803ACD2  40B2              SXTB    R0, R0
  0803ACD4  00EBD070          ADD.W   R0, R0, R0,LSR#31
  0803ACD8  4FEA6008          MOV.W   R8, R0,ASR#1
  0803ACDC  6421              MOVS    R1, #0x64 ; 'd'
  0803ACDE  02A8              ADD     R0, SP, #0x88+var_80
  0803ACE0  F5F7B2FC          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  0803ACE4  95F90100          LDRSB.W R0, [R5,#1]
  0803ACE8  A178              LDRB    R1, [R4,#2]
  0803ACEA  00EB5101          ADD.W   R1, R0, R1,LSR#1
  0803ACEE  4144              ADD     R1, R8
  0803ACF0  491C              ADDS    R1, R1, #1
  0803ACF2  CFB2              UXTB    R7, R1
  0803ACF4  C0F10F00          RSB.W   R0, R0, #0xF
  0803ACF8  C0B2              UXTB    R0, R0
  0803ACFA  DFF8B86C          LDR.W   R6, =unk_804B624  ; XREF OUT: 0x0803B9B4:off_803B9B4, 0x0804B624:unk_804B624
  0803ACFE  2978              LDRB    R1, [R5]
  0803AD00  0029              CMP     R1, #0
  0803AD02  3A46              MOV     R2, R7
  0803AD04  07D0              BEQ     loc_803AD16  ; XREF OUT: 0x0803AD16:loc_803AD16
  0803AD06  F168              LDR     R1, [R6,#(dword_804B630 - 0x804B624)]  ; XREF OUT: 0x0804B630:dword_804B630
  0803AD08  4118              ADDS    R1, R0, R1
  0803AD0A  02A8              ADD     R0, SP, #0x88+var_80
  0803AD0C  F5F7BCFC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803AD10  96F80990          LDRB.W  R9, [R6,#(byte_804B62D - 0x804B624)]  ; XREF OUT: 0x0804B62D:byte_804B62D
  0803AD14  06E0              B       loc_803AD24  ; XREF OUT: 0x0803AD24:loc_803AD24
loc_803AD16:
  ; XREF IN: 0x0803AD04(Code_Near_Jump)
  0803AD16  7168              LDR     R1, [R6,#(dword_804B628 - 0x804B624)]  ; XREF OUT: 0x0804B628:dword_804B628
  0803AD18  4118              ADDS    R1, R0, R1
  0803AD1A  02A8              ADD     R0, SP, #0x88+var_80
  0803AD1C  F5F7B4FC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803AD20  96F80190          LDRB.W  R9, [R6,#(byte_804B625 - 0x804B624)]  ; XREF OUT: 0x0804B625:byte_804B625
loc_803AD24:
  ; XREF IN: 0x0803AD14(Code_Near_Jump)
  0803AD24  8DF80070          STRB.W  R7, [SP,#0x88+var_88]
  0803AD28  A078              LDRB    R0, [R4,#2]
  0803AD2A  C11B              SUBS    R1, R0, R7
  0803AD2C  CFB2              UXTB    R7, R1
  0803AD2E  95F90210          LDRSB.W R1, [R5,#2]
  0803AD32  C1F13B01          RSB.W   R1, R1, #0x3B ; ';'
  0803AD36  091A              SUBS    R1, R1, R0
  0803AD38  00F0FE00          AND.W   R0, R0, #0xFE
  0803AD3C  4018              ADDS    R0, R0, R1
  0803AD3E  95F90110          LDRSB.W R1, [R5,#1]
  0803AD42  0818              ADDS    R0, R1, R0
  0803AD44  4044              ADD     R0, R8
  0803AD46  411C              ADDS    R1, R0, #1
  0803AD48  C9B2              UXTB    R1, R1
  0803AD4A  9DF80000          LDRB.W  R0, [SP,#0x88+var_88]
  0803AD4E  02AA              ADD     R2, SP, #0x88+var_80
  0803AD50  8018              ADDS    R0, R0, R2
  0803AD52  2A78              LDRB    R2, [R5]
  0803AD54  002A              CMP     R2, #0
  0803AD56  3A46              MOV     R2, R7
  0803AD58  14BF              ITE NE
  0803AD5A  F368              LDRNE   R3, [R6,#(dword_804B630 - 0x804B624)]  ; XREF OUT: 0x0804B630:dword_804B630
  0803AD5C  7368              LDREQ   R3, [R6,#(dword_804B628 - 0x804B624)]  ; XREF OUT: 0x0804B628:dword_804B628
  0803AD5E  C918              ADDS    R1, R1, R3
  0803AD60  F5F792FC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803AD64  02A8              ADD     R0, SP, #0x88+var_80
  0803AD66  817B              LDRB    R1, [R0,#0xE]
  0803AD68  41F0E001          ORR.W   R1, R1, #0xE0
  0803AD6C  8173              STRB    R1, [R0,#0xE]
  0803AD6E  0190              STR     R0, [SP,#0x88+var_84]
  0803AD70  9DF80000          LDRB.W  R0, [SP,#0x88+var_88]
  0803AD74  3818              ADDS    R0, R7, R0
  0803AD76  8DF80000          STRB.W  R0, [SP,#0x88+var_88]
  0803AD7A  8DF80190          STRB.W  R9, [SP,#0x88+var_87]
  0803AD7E  0023              MOVS    R3, #0
  0803AD80  6278              LDRB    R2, [R4,#1]
  0803AD82  2178              LDRB    R1, [R4]
  0803AD84  00A8              ADD     R0, SP, #0x88+var_88
  0803AD86  C9F706FC          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803AD8A  E878              LDRB    R0, [R5,#3]
  0803AD8C  48B1              CBZ     R0, loc_803ADA2  ; XREF OUT: 0x0803ADA2:loc_803ADA2
  0803AD8E  0023              MOVS    R3, #0
  0803AD90  6278              LDRB    R2, [R4,#1]
  0803AD92  2078              LDRB    R0, [R4]
  0803AD94  00F11B01          ADD.W   R1, R0, #0x1B
  0803AD98  C9B2              UXTB    R1, R1
  0803AD9A  06F11000          ADD.W   R0, R6, #0x10
  0803AD9E  C9F7FAFB          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_803ADA2:
  ; XREF IN: 0x0803AC78(Code_Near_Jump), 0x0803AC90(Code_Near_Jump), 0x0803AD8C(Code_Near_Jump)
  0803ADA2  1BB0              ADD     SP, SP, #0x6C ; 'l'
  0803ADA4  BDE8F083          POP.W   {R4-R9,PC}
