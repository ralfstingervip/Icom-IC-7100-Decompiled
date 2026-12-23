; ============================================================================
; Function: sub_80409A8
; Address:  0x080409A8 - 0x08040A7A (size=210 bytes, chunks=1)
; Callers (2):
;   <- 0x08031E0C (sub_8031DD8) [Code_Near_Call]
;   <- 0x080647E0 (sub_80647CE) [Code_Near_Call]
; Callees (4):
;   -> 0x080306A8 (sub_8030688) [Code_Near_Call]
;   -> 0x08033318 (sub_8033318) [Code_Near_Call]
;   -> 0x080333F0 (sub_80333F0) [Code_Near_Call]
;   -> 0x0803340E (sub_803340E) [Code_Near_Call]
; ============================================================================

sub_80409A8:
  ; XREF IN: 0x08031E0C(Code_Near_Call), 0x080647E0(Code_Near_Call), 0x08040702(Data_Read), 0x0804070A(Data_Offset)
  080409A8  2DE9F041          PUSH.W  {R4-R8,LR}
  080409AC  8AB0              SUB     SP, SP, #0x28
  080409AE  0546              MOV     R5, R0
loc_80409B0:
  ; XREF IN: 0x0804070C(Data_Read)
  080409B0  0C46              MOV     R4, R1
  080409B2  00A8              ADD     R0, SP, #0x40+var_40
  080409B4  0FF2CC01          ADR.W   R1, unk_8040A84  ; XREF OUT: 0x08040A84:unk_8040A84
loc_80409B8:
  ; XREF IN: 0x08040714(Data_Read)
  080409B8  2422              MOVS    R2, #0x24 ; '$'
  080409BA  EFF775FE          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
  080409BE  2846              MOV     R0, R5
loc_80409C0:
  ; XREF IN: 0x0804071C(Data_Read)
  080409C0  F2F7AAFC          BL      sub_8033318  ; XREF OUT: 0x08033318:sub_8033318
  080409C4  8046              MOV     R8, R0
  080409C6  2D4E              LDR     R6, =dword_20013440  ; XREF OUT: 0x08040A7C:off_8040A7C, 0x20013440:dword_20013440
  080409C8  7079              LDRB    R0, [R6,#(word_20013444+1 - 0x20013440)]  ; XREF OUT: 0x20013445
  080409CA  10B1              CBZ     R0, loc_80409D2  ; XREF OUT: 0x080409D2:loc_80409D2
  080409CC  6FF01808          MOV     R8, #0xFFFFFFE7
  080409D0  4FE0              B       loc_8040A72  ; XREF OUT: 0x08040A72:loc_8040A72
loc_80409D2:
  ; XREF IN: 0x080409CA(Code_Near_Jump)
  080409D2  B8F1000F          CMP.W   R8, #0
  080409D6  4CD4              BMI     loc_8040A72  ; XREF OUT: 0x08040A72:loc_8040A72
  080409D8  294F              LDR     R7, =off_8066FA4  ; XREF OUT: 0x08040A80:off_8040A80, 0x08066FA4:off_8066FA4
  080409DA  7869              LDR     R0, [R7,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  080409DC  50F82850          LDR.W   R5, [R0,R8,LSL#2]
  080409E0  F2F706FD          BL      sub_80333F0  ; XREF OUT: 0x080333F0:sub_80333F0
  080409E4  7089              LDRH    R0, [R6,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
  080409E6  8045              CMP     R8, R0
  080409E8  04BF              ITT EQ
  080409EA  0120              MOVEQ   R0, #1
  080409EC  2060              STREQ   R0, [R4]
  080409EE  33D0              BEQ     loc_8040A58  ; XREF OUT: 0x08040A58:loc_8040A58
  080409F0  A879              LDRB    R0, [R5,#6]
  080409F2  8106              LSLS    R1, R0, #0x1A
  080409F4  44BF              ITT MI
  080409F6  0420              MOVMI   R0, #4
  080409F8  2060              STRMI   R0, [R4]
  080409FA  04D4              BMI     loc_8040A06  ; XREF OUT: 0x08040A06:loc_8040A06
  080409FC  00F01600          AND.W   R0, R0, #0x16
  08040A00  2060              STR     R0, [R4]
  08040A02  0428              CMP     R0, #4
  08040A04  28D1              BNE     loc_8040A58  ; XREF OUT: 0x08040A58:loc_8040A58
loc_8040A06:
  ; XREF IN: 0x080409FA(Code_Near_Jump)
  08040A06  287A              LDRB    R0, [R5,#8]
  08040A08  0100              MOVS    R1, R0
  08040A0A  0BD0              BEQ     loc_8040A24  ; XREF OUT: 0x08040A24:loc_8040A24
  08040A0C  3A68              LDR     R2, [R7]; unk_8066F14  ; XREF OUT: 0x08066F14:unk_8066F14, 0x08066FA4:off_8066FA4
  08040A0E  805C              LDRB    R0, [R0,R2]
  08040A10  0011              ASRS    R0, R0, #4
  08040A12  00AA              ADD     R2, SP, #0x40+var_40
  08040A14  02EB8000          ADD.W   R0, R2, R0,LSL#2
  08040A18  50F8080C          LDR.W   R0, [R0,#-8]
  08040A1C  1028              CMP     R0, #0x10
  08040A1E  06D1              BNE     loc_8040A2E  ; XREF OUT: 0x08040A2E:loc_8040A2E
  08040A20  491E              SUBS    R1, R1, #1
  08040A22  04E0              B       loc_8040A2E  ; XREF OUT: 0x08040A2E:loc_8040A2E
loc_8040A24:
  ; XREF IN: 0x08040A0A(Code_Near_Jump)
  08040A24  A879              LDRB    R0, [R5,#6]
  08040A26  4006              LSLS    R0, R0, #0x19
  08040A28  4CBF              ITE MI
  08040A2A  0120              MOVMI   R0, #1
  08040A2C  0220              MOVPL   R0, #2
loc_8040A2E:
  ; XREF IN: 0x08040A1E(Code_Near_Jump), 0x08040A22(Code_Near_Jump)
  08040A2E  E060              STR     R0, [R4,#0xC]
  08040A30  2161              STR     R1, [R4,#0x10]
  08040A32  A879              LDRB    R0, [R5,#6]
  08040A34  0006              LSLS    R0, R0, #0x18
  08040A36  0CD5              BPL     loc_8040A52  ; XREF OUT: 0x08040A52:loc_8040A52
  08040A38  2868              LDR     R0, [R5]
  08040A3A  3169              LDR     R1, [R6,#(dword_20013450 - 0x20013440)]  ; XREF OUT: 0x20013450:dword_20013450
  08040A3C  401A              SUBS    R0, R0, R1
  08040A3E  398B              LDRH    R1, [R7,#(word_8066FBC - 0x8066FA4)]  ; XREF OUT: 0x08066FBC:word_8066FBC
  08040A40  B0FBF1F2          UDIV.W  R2, R0, R1
  08040A44  4A43              MULS    R2, R1
  08040A46  9042              CMP     R0, R2
  08040A48  08BF              IT EQ
  08040A4A  501A              SUBEQ   R0, R2, R1
  08040A4C  03D0              BEQ     loc_8040A56  ; XREF OUT: 0x08040A56:loc_8040A56
  08040A4E  6261              STR     R2, [R4,#0x14]
  08040A50  02E0              B       loc_8040A58  ; XREF OUT: 0x08040A58:loc_8040A58
loc_8040A52:
  ; XREF IN: 0x08040A36(Code_Near_Jump)
  08040A52  4FF0FF30          MOV.W   R0, #0xFFFFFFFF
loc_8040A56:
  ; XREF IN: 0x08040A4C(Code_Near_Jump)
  08040A56  6061              STR     R0, [R4,#0x14]
loc_8040A58:
  ; XREF IN: 0x080409EE(Code_Near_Jump), 0x08040A04(Code_Near_Jump), 0x08040A50(Code_Near_Jump)
  08040A58  687A              LDRB    R0, [R5,#9]
  08040A5A  6060              STR     R0, [R4,#4]
  08040A5C  687A              LDRB    R0, [R5,#9]
  08040A5E  A060              STR     R0, [R4,#8]
  08040A60  E87A              LDRB    R0, [R5,#0xB]
  08040A62  A061              STR     R0, [R4,#0x18]
  08040A64  A87A              LDRB    R0, [R5,#0xA]
  08040A66  E061              STR     R0, [R4,#0x1C]
  08040A68  0020              MOVS    R0, #0
  08040A6A  2062              STR     R0, [R4,#0x20]
  08040A6C  F2F7CFFC          BL      sub_803340E  ; XREF OUT: 0x0803340E:sub_803340E
  08040A70  8046              MOV     R8, R0
loc_8040A72:
  ; XREF IN: 0x080409D0(Code_Near_Jump), 0x080409D6(Code_Near_Jump)
  08040A72  4046              MOV     R0, R8
  08040A74  0AB0              ADD     SP, SP, #0x28 ; '('
  08040A76  BDE8F081          POP.W   {R4-R8,PC}
