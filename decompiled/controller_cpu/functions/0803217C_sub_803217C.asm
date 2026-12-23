; ============================================================================
; Function: sub_803217C
; Address:  0x0803217C - 0x08032278 (size=252 bytes, chunks=1)
; Callers (1):
;   <- 0x08064C0E (sub_8064C00) [Code_Near_Call]
; Callees (9):
;   -> 0x08001E66 (sub_8001E66) [Code_Near_Call]
;   -> 0x08040AA8 (sub_8040AA8) [Code_Near_Call]
;   -> 0x08033924 (sub_8033924) [Code_Near_Call]
;   -> 0x08001CEE (sub_8001CEE) [Code_Near_Call]
;   -> 0x08001E90 (sub_8001E90) [Code_Near_Call]
;   -> 0x080022AE (sub_80022AE) [Code_Near_Call]
;   -> 0x0800203C (sub_800203C) [Code_Near_Call]
;   -> 0x080022D4 (sub_80022D4) [Code_Near_Call]
;   -> 0x080022C0 (sub_80022C0) [Code_Near_Call]
; ============================================================================

sub_803217C:
  ; XREF IN: 0x08064C0E(Code_Near_Call)
  0803217C  10B5              PUSH    {R4,LR}
  0803217E  86B0              SUB     SP, SP, #0x18
  08032180  D948              LDR     R0, =byte_20001F1C  ; XREF OUT: 0x080324E8:off_80324E8, 0x20001F1C:byte_20001F1C
  08032182  0021              MOVS    R1, #0
  08032184  C180              STRH    R1, [R0,#(word_20001F22 - 0x20001F1C)]  ; XREF OUT: 0x20001F22:word_20001F22
  08032186  0181              STRH    R1, [R0,#(word_20001F24 - 0x20001F1C)]  ; XREF OUT: 0x20001F24:word_20001F24
  08032188  4170              STRB    R1, [R0,#(byte_20001F1D - 0x20001F1C)]  ; XREF OUT: 0x20001F1D:byte_20001F1D
  0803218A  D849              LDR     R1, =word_20001F10  ; XREF OUT: 0x080324EC:off_80324EC, 0x20001F10:word_20001F10
  0803218C  0022              MOVS    R2, #0
  0803218E  8A70              STRB    R2, [R1,#(word_20001F12 - 0x20001F10)]  ; XREF OUT: 0x20001F12:word_20001F12
  08032190  8270              STRB    R2, [R0,#(byte_20001F1E - 0x20001F1C)]  ; XREF OUT: 0x20001F1E:byte_20001F1E
  08032192  C270              STRB    R2, [R0,#(byte_20001F1F - 0x20001F1C)]  ; XREF OUT: 0x20001F1F:byte_20001F1F
  08032194  0121              MOVS    R1, #1
  08032196  0171              STRB    R1, [R0,#(byte_20001F20 - 0x20001F1C)]  ; XREF OUT: 0x20001F20:byte_20001F20
  08032198  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F1C:byte_20001F1C
  0803219A  72B6              CPSID   I
  0803219C  0021              MOVS    R1, #0
  0803219E  0320              MOVS    R0, #3
  080321A0  CFF761FE          BL      sub_8001E66  ; XREF OUT: 0x08001E66:sub_8001E66
  080321A4  0120              MOVS    R0, #1
  080321A6  0190              STR     R0, [SP,#0x20+var_1C]
  080321A8  0020              MOVS    R0, #0
  080321AA  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  080321AE  1020              MOVS    R0, #0x10
  080321B0  8DF80900          STRB.W  R0, [SP,#0x20+var_17]
  080321B4  0120              MOVS    R0, #1
  080321B6  8DF80A00          STRB.W  R0, [SP,#0x20+var_16]
  080321BA  01A8              ADD     R0, SP, #0x20+var_1C
  080321BC  0EF074FC          BL      sub_8040AA8  ; XREF OUT: 0x08040AA8:sub_8040AA8
  080321C0  0620              MOVS    R0, #6
  080321C2  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  080321C6  0120              MOVS    R0, #1
  080321C8  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  080321CC  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  080321D0  0020              MOVS    R0, #0
  080321D2  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  080321D6  00A8              ADD     R0, SP, #0x20+var_20
  080321D8  01F0A4FB          BL      sub_8033924  ; XREF OUT: 0x08033924:sub_8033924
  080321DC  0121              MOVS    R1, #1
  080321DE  0320              MOVS    R0, #3
  080321E0  CFF741FE          BL      sub_8001E66  ; XREF OUT: 0x08001E66:sub_8001E66
  080321E4  0220              MOVS    R0, #2
  080321E6  0190              STR     R0, [SP,#0x20+var_1C]
  080321E8  0020              MOVS    R0, #0
  080321EA  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  080321EE  1020              MOVS    R0, #0x10
  080321F0  8DF80900          STRB.W  R0, [SP,#0x20+var_17]
  080321F4  0120              MOVS    R0, #1
  080321F6  8DF80A00          STRB.W  R0, [SP,#0x20+var_16]
  080321FA  01A8              ADD     R0, SP, #0x20+var_1C
  080321FC  0EF054FC          BL      sub_8040AA8  ; XREF OUT: 0x08040AA8:sub_8040AA8
  08032200  0720              MOVS    R0, #7
  08032202  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08032206  0120              MOVS    R0, #1
  08032208  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0803220C  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08032210  0020              MOVS    R0, #0
  08032212  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  08032216  00A8              ADD     R0, SP, #0x20+var_20
  08032218  01F084FB          BL      sub_8033924  ; XREF OUT: 0x08033924:sub_8033924
  0803221C  0121              MOVS    R1, #1
  0803221E  1020              MOVS    R0, #0x10
  08032220  CFF765FD          BL      sub_8001CEE  ; XREF OUT: 0x08001CEE:sub_8001CEE
  08032224  B24C              LDR     R4, =TIM6_CR1  ; XREF OUT: 0x080324F0:off_80324F0, 0x40001000:TIM6_CR1
  08032226  2046              MOV     R0, R4
  08032228  CFF732FE          BL      sub_8001E90  ; XREF OUT: 0x08001E90:sub_8001E90
  0803222C  03A8              ADD     R0, SP, #0x20+var_14
  0803222E  D0F73EF8          BL      sub_80022AE  ; XREF OUT: 0x080022AE:sub_80022AE
  08032232  7A20              MOVS    R0, #0x7A ; 'z'
  08032234  ADF81000          STRH.W  R0, [SP,#0x20+var_10]
  08032238  1F20              MOVS    R0, #0x1F
  0803223A  ADF80C00          STRH.W  R0, [SP,#0x20+var_14]
  0803223E  03A9              ADD     R1, SP, #0x20+var_14
  08032240  2046              MOV     R0, R4
  08032242  CFF7FBFE          BL      sub_800203C  ; XREF OUT: 0x0800203C:sub_800203C
  08032246  3620              MOVS    R0, #0x36 ; '6'
  08032248  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0803224C  0120              MOVS    R0, #1
  0803224E  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08032252  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08032256  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  0803225A  00A8              ADD     R0, SP, #0x20+var_20
  0803225C  01F062FB          BL      sub_8033924  ; XREF OUT: 0x08033924:sub_8033924
  08032260  0122              MOVS    R2, #1
  08032262  1146              MOV     R1, R2
  08032264  2046              MOV     R0, R4
  08032266  D0F735F8          BL      sub_80022D4  ; XREF OUT: 0x080022D4:sub_80022D4
  0803226A  0121              MOVS    R1, #1
  0803226C  2046              MOV     R0, R4
  0803226E  D0F727F8          BL      sub_80022C0  ; XREF OUT: 0x080022C0:sub_80022C0
  08032272  62B6              CPSIE   I
  08032274  06B0              ADD     SP, SP, #0x18
  08032276  10BD              POP     {R4,PC}
