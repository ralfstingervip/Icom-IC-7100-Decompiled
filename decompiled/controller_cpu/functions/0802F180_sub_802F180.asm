; ============================================================================
; Function: sub_802F180
; Address:  0x0802F180 - 0x0802F270 (size=240 bytes, chunks=1)
; Callers (1):
;   <- 0x08033DE0 (sub_8033990) [Code_Near_Call]
; Callees (2):
;   -> 0x08030046 (sub_8030046) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
; ============================================================================

sub_802F180:
  ; XREF IN: 0x08033DE0(Code_Near_Call)
  0802F180  70B5              PUSH    {R4-R6,LR}
  0802F182  84B0              SUB     SP, SP, #0x10
  0802F184  0546              MOV     R5, R0
  0802F186  0C46              MOV     R4, R1
  0802F188  8DF80850          STRB.W  R5, [SP,#0x20+var_18]
  0802F18C  DFF8546A          LDR.W   R6, =unk_20001044  ; XREF OUT: 0x0802FBE4:off_802FBE4, 0x20001044:unk_20001044
  0802F190  0121              MOVS    R1, #1
  0802F192  06F12B00          ADD.W   R0, R6, #0x2B ; '+'
  0802F196  00F056FF          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0802F19A  0020              MOVS    R0, #0
  0802F19C  0190              STR     R0, [SP,#0x20+var_1C]
  0802F19E  64B2              SXTB    R4, R4
  0802F1A0  0094              STR     R4, [SP,#0x20+var_20]
  0802F1A2  02AB              ADD     R3, SP, #0x20+var_18
  0802F1A4  0122              MOVS    R2, #1
  0802F1A6  06F12B01          ADD.W   R1, R6, #0x2B ; '+'
  0802F1AA  0220              MOVS    R0, #2
  0802F1AC  D5F7F8FC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0802F1B0  A81D              ADDS    R0, R5, #6
  0802F1B2  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0802F1B6  0121              MOVS    R1, #1
  0802F1B8  06F12C00          ADD.W   R0, R6, #0x2C ; ','
  0802F1BC  00F043FF          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0802F1C0  0020              MOVS    R0, #0
  0802F1C2  0190              STR     R0, [SP,#0x20+var_1C]
  0802F1C4  0094              STR     R4, [SP,#0x20+var_20]
  0802F1C6  02AB              ADD     R3, SP, #0x20+var_18
  0802F1C8  0122              MOVS    R2, #1
  0802F1CA  06F12C01          ADD.W   R1, R6, #0x2C ; ','
  0802F1CE  0220              MOVS    R0, #2
  0802F1D0  D5F7E6FC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0802F1D4  05F10D00          ADD.W   R0, R5, #0xD
  0802F1D8  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0802F1DC  0121              MOVS    R1, #1
  0802F1DE  06F12D00          ADD.W   R0, R6, #0x2D ; '-'
  0802F1E2  00F030FF          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0802F1E6  0020              MOVS    R0, #0
  0802F1E8  0190              STR     R0, [SP,#0x20+var_1C]
  0802F1EA  0094              STR     R4, [SP,#0x20+var_20]
  0802F1EC  02AB              ADD     R3, SP, #0x20+var_18
  0802F1EE  0122              MOVS    R2, #1
  0802F1F0  06F12D01          ADD.W   R1, R6, #0x2D ; '-'
  0802F1F4  0220              MOVS    R0, #2
  0802F1F6  D5F7D3FC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0802F1FA  05F10F00          ADD.W   R0, R5, #0xF
  0802F1FE  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0802F202  0121              MOVS    R1, #1
  0802F204  06F12E00          ADD.W   R0, R6, #0x2E ; '.'
  0802F208  00F01DFF          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0802F20C  0020              MOVS    R0, #0
  0802F20E  0190              STR     R0, [SP,#0x20+var_1C]
  0802F210  0094              STR     R4, [SP,#0x20+var_20]
  0802F212  02AB              ADD     R3, SP, #0x20+var_18
  0802F214  0122              MOVS    R2, #1
  0802F216  06F12E01          ADD.W   R1, R6, #0x2E ; '.'
  0802F21A  0220              MOVS    R0, #2
  0802F21C  D5F7C0FC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0802F220  05F11500          ADD.W   R0, R5, #0x15
  0802F224  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0802F228  0121              MOVS    R1, #1
  0802F22A  06F12F00          ADD.W   R0, R6, #0x2F ; '/'
  0802F22E  00F00AFF          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0802F232  0020              MOVS    R0, #0
  0802F234  0190              STR     R0, [SP,#0x20+var_1C]
  0802F236  0094              STR     R4, [SP,#0x20+var_20]
  0802F238  02AB              ADD     R3, SP, #0x20+var_18
  0802F23A  0122              MOVS    R2, #1
  0802F23C  06F12F01          ADD.W   R1, R6, #0x2F ; '/'
  0802F240  0220              MOVS    R0, #2
  0802F242  D5F7ADFC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0802F246  05F11B00          ADD.W   R0, R5, #0x1B
  0802F24A  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  0802F24E  0121              MOVS    R1, #1
  0802F250  06F13000          ADD.W   R0, R6, #0x30 ; '0'
  0802F254  00F0F7FE          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0802F258  0020              MOVS    R0, #0
  0802F25A  0190              STR     R0, [SP,#0x20+var_1C]
  0802F25C  0094              STR     R4, [SP,#0x20+var_20]
  0802F25E  02AB              ADD     R3, SP, #0x20+var_18
  0802F260  0122              MOVS    R2, #1
  0802F262  06F13001          ADD.W   R1, R6, #0x30 ; '0'
  0802F266  0220              MOVS    R0, #2
  0802F268  D5F79AFC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0802F26C  04B0              ADD     SP, SP, #0x10
  0802F26E  70BD              POP     {R4-R6,PC}
