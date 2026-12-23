; ============================================================================
; Function: sub_803DB9E
; Address:  0x0803DB9E - 0x0803DCB4 (size=278 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C066 (sub_803C038) [Code_Near_Jump]
; Callees (6):
;   -> 0x0803E2BE (sub_803E2BE) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803E600 (sub_803E570) [Code_Near_Jump]
; ============================================================================

sub_803DB9E:
  ; XREF IN: 0x0803C066(Code_Near_Jump)
  0803DB9E  2DE9F043          PUSH.W  {R4-R9,LR}
  0803DBA2  87B0              SUB     SP, SP, #0x1C
  0803DBA4  0020              MOVS    R0, #0
  0803DBA6  ADF80C00          STRH.W  R0, [SP,#0x38+var_2C]
  0803DBAA  8DF81A00          STRB.W  R0, [SP,#0x38+var_1E]
  0803DBAE  8DF81900          STRB.W  R0, [SP,#0x38+var_1F]
  0803DBB2  0024              MOVS    R4, #0
  0803DBB4  0725              MOVS    R5, #7
  0803DBB6  DFF82889          LDR.W   R8, =unk_20001044  ; XREF OUT: 0x0803E4E0:off_803E4E0, 0x20001044:unk_20001044
  0803DBBA  C146              MOV     R9, R8
  0803DBBC  DFF8586D          LDR.W   R6, =0x8062CA4  ; XREF OUT: 0x0803E918:dword_803E918
loc_803DBC0:
  ; XREF IN: 0x0803DCAE(Code_Near_Jump)
  0803DBC0  0A20              MOVS    R0, #0xA
  0803DBC2  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803DBC6  9220              MOVS    R0, #0x92
  0803DBC8  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803DBCC  1D20              MOVS    R0, #0x1D
  0803DBCE  8DF80B00          STRB.W  R0, [SP,#0x38+var_2D]
  0803DBD2  8DF80950          STRB.W  R5, [SP,#0x38+var_2F]
  0803DBD6  E1B2              UXTB    R1, R4
  0803DBD8  02A8              ADD     R0, SP, #0x38+var_30
  0803DBDA  00F070FB          BL      sub_803E2BE  ; XREF OUT: 0x0803E2BE:sub_803E2BE
  0803DBDE  99F85202          LDRB.W  R0, [R9,#0x252]
  0803DBE2  FF28              CMP     R0, #0xFF
  0803DBE4  5ED0              BEQ     loc_803DCA4  ; XREF OUT: 0x0803DCA4:loc_803DCA4
  0803DBE6  1320              MOVS    R0, #0x13
  0803DBE8  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803DBEC  9DF80900          LDRB.W  R0, [SP,#0x38+var_2F]
  0803DBF0  0A30              ADDS    R0, #0xA
  0803DBF2  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803DBF6  8420              MOVS    R0, #0x84
  0803DBF8  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803DBFC  0020              MOVS    R0, #0
  0803DBFE  8DF80B00          STRB.W  R0, [SP,#0x38+var_2D]
  0803DC02  0DF10E02          ADD.W   R2, SP, #0x38+var_2A
  0803DC06  0021              MOVS    R1, #0
  0803DC08  04A8              ADD     R0, SP, #0x38+var_28
  0803DC0A  02F04CFC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803DC0E  98F84F02          LDRB.W  R0, [R8,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0803DC12  0101              LSLS    R1, R0, #4
  0803DC14  8819              ADDS    R0, R1, R6
  0803DC16  9DF81020          LDRB.W  R2, [SP,#0x38+var_28]
  0803DC1A  072A              CMP     R2, #7
  0803DC1C  19D1              BNE     loc_803DC52  ; XREF OUT: 0x0803DC52:loc_803DC52
  0803DC1E  C278              LDRB    R2, [R0,#3]
  0803DC20  12B1              CBZ     R2, loc_803DC28  ; XREF OUT: 0x0803DC28:loc_803DC28
  0803DC22  0622              MOVS    R2, #6
  0803DC24  8DF81020          STRB.W  R2, [SP,#0x38+var_28]
loc_803DC28:
  ; XREF IN: 0x0803DC20(Code_Near_Jump)
  0803DC28  895D              LDRB    R1, [R1,R6]
  0803DC2A  99F85222          LDRB.W  R2, [R9,#0x252]
  0803DC2E  5118              ADDS    R1, R2, R1
  0803DC30  491C              ADDS    R1, R1, #1
  0803DC32  CFB2              UXTB    R7, R1
  0803DC34  C068              LDR     R0, [R0,#0xC]
  0803DC36  50F82700          LDR.W   R0, [R0,R7,LSL#2]
  0803DC3A  F2F76FFD          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0803DC3E  8DF81800          STRB.W  R0, [SP,#0x38+var_20]
  0803DC42  98F84F02          LDRB.W  R0, [R8,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0803DC46  06EB0010          ADD.W   R0, R6, R0,LSL#4
  0803DC4A  C068              LDR     R0, [R0,#0xC]
  0803DC4C  50F82700          LDR.W   R0, [R0,R7,LSL#2]
  0803DC50  11E0              B       loc_803DC76  ; XREF OUT: 0x0803DC76:loc_803DC76
loc_803DC52:
  ; XREF IN: 0x0803DC1C(Code_Near_Jump)
  0803DC52  99F85212          LDRB.W  R1, [R9,#0x252]
  0803DC56  C068              LDR     R0, [R0,#0xC]
  0803DC58  50F82100          LDR.W   R0, [R0,R1,LSL#2]
  0803DC5C  F2F75EFD          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0803DC60  8DF81800          STRB.W  R0, [SP,#0x38+var_20]
  0803DC64  99F85202          LDRB.W  R0, [R9,#0x252]
  0803DC68  98F84F12          LDRB.W  R1, [R8,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0803DC6C  06EB0111          ADD.W   R1, R6, R1,LSL#4
  0803DC70  C968              LDR     R1, [R1,#0xC]
  0803DC72  51F82000          LDR.W   R0, [R1,R0,LSL#2]
loc_803DC76:
  ; XREF IN: 0x0803DC50(Code_Near_Jump)
  0803DC76  0590              STR     R0, [SP,#0x38+var_24]
  0803DC78  03A8              ADD     R0, SP, #0x38+var_2C
  0803DC7A  0190              STR     R0, [SP,#0x38+var_34]
  0803DC7C  0DF10D00          ADD.W   R0, SP, #0x38+var_2C+1
  0803DC80  0090              STR     R0, [SP,#0x38+var_38]
  0803DC82  9DF80A30          LDRB.W  R3, [SP,#0x38+var_2E]
  0803DC86  04AA              ADD     R2, SP, #0x38+var_28
  0803DC88  E1B2              UXTB    R1, R4
  0803DC8A  0C20              MOVS    R0, #0xC
  0803DC8C  00F032FC          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803DC90  9DF80C00          LDRB.W  R0, [SP,#0x38+var_2C]
  0803DC94  0090              STR     R0, [SP,#0x38+var_38]
  0803DC96  9DF80D30          LDRB.W  R3, [SP,#0x38+var_2C+1]
  0803DC9A  0022              MOVS    R2, #0
  0803DC9C  04A9              ADD     R1, SP, #0x38+var_28
  0803DC9E  02A8              ADD     R0, SP, #0x38+var_30
  0803DCA0  FCF7DDFC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_803DCA4:
  ; XREF IN: 0x0803DBE4(Code_Near_Jump)
  0803DCA4  641C              ADDS    R4, R4, #1
  0803DCA6  09F23209          ADDW    R9, R9, #0x32 ; '2'
  0803DCAA  1C35              ADDS    R5, #0x1C
  0803DCAC  042C              CMP     R4, #4
  0803DCAE  87DB              BLT     loc_803DBC0  ; XREF OUT: 0x0803DBC0:loc_803DBC0
  0803DCB0  00F0A6BC          B.W     loc_803E600  ; XREF OUT: 0x0803E600:loc_803E600
