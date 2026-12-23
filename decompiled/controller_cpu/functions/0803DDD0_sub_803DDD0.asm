; ============================================================================
; Function: sub_803DDD0
; Address:  0x0803DDD0 - 0x0803DEE4 (size=276 bytes, chunks=1)
; Callers (2):
;   <- 0x0803C06A (sub_803C038) [Code_Near_Jump]
;   <- 0x0803C1B0 (sub_803C10E) [Code_Near_Jump]
; Callees (7):
;   -> 0x0803E2BE (sub_803E2BE) [Code_Near_Call]
;   -> 0x08030046 (sub_8030046) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
; ============================================================================

sub_803DDD0:
  ; XREF IN: 0x0803C06A(Code_Near_Jump)
  0803DDD0  2DE9F043          PUSH.W  {R4-R9,LR}
  0803DDD4  89B0              SUB     SP, SP, #0x24
  0803DDD6  0020              MOVS    R0, #0
  0803DDD8  ADF80C00          STRH.W  R0, [SP,#0x40+var_34]
  0803DDDC  8DF81E00          STRB.W  R0, [SP,#0x40+var_22]
  0803DDE0  8DF81D00          STRB.W  R0, [SP,#0x40+var_23]
  0803DDE4  0024              MOVS    R4, #0
  0803DDE6  0725              MOVS    R5, #7
  0803DDE8  DFF8F486          LDR.W   R8, =unk_20001044  ; XREF OUT: 0x0803E4E0:off_803E4E0, 0x20001044:unk_20001044
  0803DDEC  0A27              MOVS    R7, #0xA
  0803DDEE  04AE              ADD     R6, SP, #0x40+var_30
loc_803DDF0:
  ; XREF IN: 0x0803DEDC(Code_Near_Jump)
  0803DDF0  8DF80870          STRB.W  R7, [SP,#0x40+var_38]
  0803DDF4  9220              MOVS    R0, #0x92
  0803DDF6  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0803DDFA  1D20              MOVS    R0, #0x1D
  0803DDFC  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0803DE00  8DF80950          STRB.W  R5, [SP,#0x40+var_37]
  0803DE04  E1B2              UXTB    R1, R4
  0803DE06  02A8              ADD     R0, SP, #0x40+var_38
  0803DE08  00F059FA          BL      sub_803E2BE  ; XREF OUT: 0x0803E2BE:sub_803E2BE
  0803DE0C  1320              MOVS    R0, #0x13
  0803DE0E  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0803DE12  9DF80900          LDRB.W  R0, [SP,#0x40+var_37]
  0803DE16  0930              ADDS    R0, #9
  0803DE18  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0803DE1C  1220              MOVS    R0, #0x12
  0803DE1E  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0803DE22  0020              MOVS    R0, #0
  0803DE24  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0803DE28  0720              MOVS    R0, #7
  0803DE2A  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  0803DE2E  0320              MOVS    R0, #3
  0803DE30  8DF81C00          STRB.W  R0, [SP,#0x40+var_24]
  0803DE34  98F85202          LDRB.W  R0, [R8,#0x252]
  0803DE38  FF28              CMP     R0, #0xFF
  0803DE3A  1ED0              BEQ     loc_803DE7A  ; XREF OUT: 0x0803DE7A:loc_803DE7A
  0803DE3C  411C              ADDS    R1, R0, #1
  0803DE3E  91FBF7F1          SDIV.W  R1, R1, R7
  0803DE42  01F13002          ADD.W   R2, R1, #0x30 ; '0'
  0803DE46  8DF81020          STRB.W  R2, [SP,#0x40+var_30]
  0803DE4A  C9B2              UXTB    R1, R1
  0803DE4C  09B9              CBNZ    R1, loc_803DE52  ; XREF OUT: 0x0803DE52:loc_803DE52
  0803DE4E  3130              ADDS    R0, #0x31 ; '1'
  0803DE50  05E0              B       loc_803DE5E  ; XREF OUT: 0x0803DE5E:loc_803DE5E
loc_803DE52:
  ; XREF IN: 0x0803DE4C(Code_Near_Jump)
  0803DE52  401C              ADDS    R0, R0, #1
  0803DE54  01EB8102          ADD.W   R2, R1, R1,LSL#2
  0803DE58  A0EB4200          SUB.W   R0, R0, R2,LSL#1
  0803DE5C  3030              ADDS    R0, #0x30 ; '0'
loc_803DE5E:
  ; XREF IN: 0x0803DE50(Code_Near_Jump)
  0803DE5E  7070              STRB    R0, [R6,#1]
  0803DE60  3A20              MOVS    R0, #0x3A ; ':'
  0803DE62  B070              STRB    R0, [R6,#2]
  0803DE64  04A8              ADD     R0, SP, #0x40+var_30
  0803DE66  0690              STR     R0, [SP,#0x40+var_28]
  0803DE68  9DF81C10          LDRB.W  R1, [SP,#0x40+var_24]
  0803DE6C  F2F7EBF8          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0803DE70  0022              MOVS    R2, #0
  0803DE72  05A9              ADD     R1, SP, #0x40+var_2C
  0803DE74  02A8              ADD     R0, SP, #0x40+var_38
  0803DE76  FCF7ADFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803DE7A:
  ; XREF IN: 0x0803DE3A(Code_Near_Jump)
  0803DE7A  2720              MOVS    R0, #0x27 ; '''
  0803DE7C  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0803DE80  7220              MOVS    R0, #0x72 ; 'r'
  0803DE82  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0803DE86  0020              MOVS    R0, #0
  0803DE88  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0803DE8C  0022              MOVS    R2, #0
  0803DE8E  05A9              ADD     R1, SP, #0x40+var_2C
  0803DE90  02F009FB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803DE94  08F25329          ADDW    R9, R8, #0x253
  0803DE98  4846              MOV     R0, R9
  0803DE9A  F2F73FFC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0803DE9E  8DF81C00          STRB.W  R0, [SP,#0x40+var_24]
  0803DEA2  CDF81890          STR.W   R9, [SP,#0x40+var_28]
  0803DEA6  03A8              ADD     R0, SP, #0x40+var_34
  0803DEA8  0190              STR     R0, [SP,#0x40+var_3C]
  0803DEAA  0DF10D00          ADD.W   R0, SP, #0x40+var_34+1
  0803DEAE  0090              STR     R0, [SP,#0x40+var_40]
  0803DEB0  9DF80A30          LDRB.W  R3, [SP,#0x40+var_36]
  0803DEB4  05AA              ADD     R2, SP, #0x40+var_2C
  0803DEB6  E1B2              UXTB    R1, R4
  0803DEB8  0C20              MOVS    R0, #0xC
  0803DEBA  00F01BFB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803DEBE  9DF80C00          LDRB.W  R0, [SP,#0x40+var_34]
  0803DEC2  0090              STR     R0, [SP,#0x40+var_40]
  0803DEC4  9DF80D30          LDRB.W  R3, [SP,#0x40+var_34+1]
  0803DEC8  0022              MOVS    R2, #0
  0803DECA  05A9              ADD     R1, SP, #0x40+var_2C
  0803DECC  02A8              ADD     R0, SP, #0x40+var_38
  0803DECE  FCF7C6FB          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803DED2  641C              ADDS    R4, R4, #1
  0803DED4  08F23208          ADDW    R8, R8, #0x32 ; '2'
  0803DED8  1C35              ADDS    R5, #0x1C
  0803DEDA  042C              CMP     R4, #4
  0803DEDC  88DB              BLT     loc_803DDF0  ; XREF OUT: 0x0803DDF0:loc_803DDF0
loc_803DEDE:
  ; XREF IN: 0x0803C1B0(Code_Near_Jump)
  0803DEDE  09B0              ADD     SP, SP, #0x24 ; '$'
  0803DEE0  BDE8F083          POP.W   {R4-R9,PC}
