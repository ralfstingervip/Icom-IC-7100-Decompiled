; ============================================================================
; Function: sub_803DAAE
; Address:  0x0803DAAE - 0x0803DB9E (size=240 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C05E (sub_803C038) [Code_Near_Jump]
; Callees (5):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
; ============================================================================

sub_803DAAE:
  ; XREF IN: 0x0803C05E(Code_Near_Jump)
  0803DAAE  F0B5              PUSH    {R4-R7,LR}
  0803DAB0  87B0              SUB     SP, SP, #0x1C
  0803DAB2  0020              MOVS    R0, #0
  0803DAB4  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803DAB8  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803DABC  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803DAC0  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  0803DAC4  0024              MOVS    R4, #0
  0803DAC6  0725              MOVS    R5, #7
  0803DAC8  DFF8146A          LDR.W   R6, =unk_20001044  ; XREF OUT: 0x0803E4E0:off_803E4E0, 0x20001044:unk_20001044
  0803DACC  DFF8487E          LDR.W   R7, =0x8062CA4  ; XREF OUT: 0x0803E918:dword_803E918
loc_803DAD0:
  ; XREF IN: 0x0803DB98(Code_Near_Jump)
  0803DAD0  0A20              MOVS    R0, #0xA
  0803DAD2  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803DAD6  9220              MOVS    R0, #0x92
  0803DAD8  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  0803DADC  1D20              MOVS    R0, #0x1D
  0803DADE  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  0803DAE2  8DF80D50          STRB.W  R5, [SP,#0x30+var_23]
  0803DAE6  2621              MOVS    R1, #0x26 ; '&'
  0803DAE8  03A8              ADD     R0, SP, #0x30+var_24
  0803DAEA  FCF7CFFC          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803DAEE  96F85202          LDRB.W  R0, [R6,#0x252]
  0803DAF2  FF28              CMP     R0, #0xFF
  0803DAF4  4BD0              BEQ     loc_803DB8E  ; XREF OUT: 0x0803DB8E:loc_803DB8E
  0803DAF6  02AA              ADD     R2, SP, #0x30+var_28
  0803DAF8  0021              MOVS    R1, #0
  0803DAFA  04A8              ADD     R0, SP, #0x30+var_20
  0803DAFC  02F0D3FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803DB00  96F85202          LDRB.W  R0, [R6,#0x252]
  0803DB04  07EB0010          ADD.W   R0, R7, R0,LSL#4
  0803DB08  9DF81010          LDRB.W  R1, [SP,#0x30+var_20]
  0803DB0C  0729              CMP     R1, #7
  0803DB0E  04D1              BNE     loc_803DB1A  ; XREF OUT: 0x0803DB1A:loc_803DB1A
  0803DB10  8178              LDRB    R1, [R0,#2]
  0803DB12  11B1              CBZ     R1, loc_803DB1A  ; XREF OUT: 0x0803DB1A:loc_803DB1A
  0803DB14  0621              MOVS    R1, #6
  0803DB16  8DF81010          STRB.W  R1, [SP,#0x30+var_20]
loc_803DB1A:
  ; XREF IN: 0x0803DB0E(Code_Near_Jump), 0x0803DB12(Code_Near_Jump)
  0803DB1A  9DF80C10          LDRB.W  R1, [SP,#0x30+var_24]
  0803DB1E  491D              ADDS    R1, R1, #5
  0803DB20  8DF80C10          STRB.W  R1, [SP,#0x30+var_24]
  0803DB24  9DF80D10          LDRB.W  R1, [SP,#0x30+var_23]
  0803DB28  0931              ADDS    R1, #9
  0803DB2A  8DF80D10          STRB.W  R1, [SP,#0x30+var_23]
  0803DB2E  8A21              MOVS    R1, #0x8A
  0803DB30  8DF80E10          STRB.W  R1, [SP,#0x30+var_22]
  0803DB34  0C21              MOVS    R1, #0xC
  0803DB36  8DF80F10          STRB.W  R1, [SP,#0x30+var_21]
  0803DB3A  9DF80810          LDRB.W  R1, [SP,#0x30+var_28]
  0803DB3E  00EB8100          ADD.W   R0, R0, R1,LSL#2
  0803DB42  4068              LDR     R0, [R0,#4]
  0803DB44  F2F7EAFD          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0803DB48  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803DB4C  9DF80800          LDRB.W  R0, [SP,#0x30+var_28]
  0803DB50  96F85212          LDRB.W  R1, [R6,#0x252]
  0803DB54  07EB0111          ADD.W   R1, R7, R1,LSL#4
  0803DB58  01EB8000          ADD.W   R0, R1, R0,LSL#2
  0803DB5C  4068              LDR     R0, [R0,#4]
  0803DB5E  0590              STR     R0, [SP,#0x30+var_1C]
  0803DB60  0DF10900          ADD.W   R0, SP, #0x30+var_27
  0803DB64  0190              STR     R0, [SP,#0x30+var_2C]
  0803DB66  0DF10A00          ADD.W   R0, SP, #0x30+var_26
  0803DB6A  0090              STR     R0, [SP,#0x30+var_30]
  0803DB6C  9DF80E30          LDRB.W  R3, [SP,#0x30+var_22]
  0803DB70  04AA              ADD     R2, SP, #0x30+var_20
  0803DB72  E1B2              UXTB    R1, R4
  0803DB74  0C20              MOVS    R0, #0xC
  0803DB76  00F0BDFC          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803DB7A  9DF80900          LDRB.W  R0, [SP,#0x30+var_27]
  0803DB7E  0090              STR     R0, [SP,#0x30+var_30]
  0803DB80  9DF80A30          LDRB.W  R3, [SP,#0x30+var_26]
  0803DB84  0022              MOVS    R2, #0
  0803DB86  04A9              ADD     R1, SP, #0x30+var_20
  0803DB88  03A8              ADD     R0, SP, #0x30+var_24
  0803DB8A  FCF768FD          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_803DB8E:
  ; XREF IN: 0x0803DAF4(Code_Near_Jump)
  0803DB8E  641C              ADDS    R4, R4, #1
  0803DB90  06F23206          ADDW    R6, R6, #0x32 ; '2'
  0803DB94  1C35              ADDS    R5, #0x1C
  0803DB96  042C              CMP     R4, #4
  0803DB98  9ADB              BLT     loc_803DAD0  ; XREF OUT: 0x0803DAD0:loc_803DAD0
  0803DB9A  07B0              ADD     SP, SP, #0x1C
  0803DB9C  F0BD              POP     {R4-R7,PC}
