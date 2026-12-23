; ============================================================================
; Function: sub_803C9E0
; Address:  0x0803C9E0 - 0x0803CA42 (size=98 bytes, chunks=1)
; Callers (1):
;   <- 0x0803BD86 (sub_803BD58) [Code_Near_Jump]
; Callees (2):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0803A76A (sub_803A76A) [Code_Near_Call]
; ============================================================================

sub_803C9E0:
  ; XREF IN: 0x0803BD86(Code_Near_Jump)
  0803C9E0  30B5              PUSH    {R4,R5,LR}
  0803C9E2  85B0              SUB     SP, SP, #0x14
  0803C9E4  0546              MOV     R5, R0
  0803C9E6  1446              MOV     R4, R2
  0803C9E8  002D              CMP     R5, #0
  0803C9EA  18BF              IT NE
  0803C9EC  002C              CMPNE   R4, #0
  0803C9EE  26D0              BEQ     loc_803CA3E  ; XREF OUT: 0x0803CA3E:loc_803CA3E
  0803C9F0  2621              MOVS    R1, #0x26 ; '&'
  0803C9F2  FDF74BFD          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803C9F6  2079              LDRB    R0, [R4,#4]
  0803C9F8  0028              CMP     R0, #0
  0803C9FA  14BF              ITE NE
  0803C9FC  0320              MOVNE   R0, #3
  0803C9FE  0720              MOVEQ   R0, #7
  0803CA00  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0803CA04  2878              LDRB    R0, [R5]
  0803CA06  401D              ADDS    R0, R0, #5
  0803CA08  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0803CA0C  6878              LDRB    R0, [R5,#1]
  0803CA0E  401D              ADDS    R0, R0, #5
  0803CA10  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0803CA14  9A20              MOVS    R0, #0x9A
  0803CA16  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0803CA1A  0C20              MOVS    R0, #0xC
  0803CA1C  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  0803CA20  0020              MOVS    R0, #0
  0803CA22  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0803CA26  4620              MOVS    R0, #0x46 ; 'F'
  0803CA28  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0803CA2C  04F20500          ADDW    R0, R4, #5
  0803CA30  0290              STR     R0, [SP,#0x20+var_18]
  0803CA32  0123              MOVS    R3, #1
  0803CA34  0622              MOVS    R2, #6
  0803CA36  01A9              ADD     R1, SP, #0x20+var_1C
  0803CA38  00A8              ADD     R0, SP, #0x20+var_20
  0803CA3A  FDF796FE          BL      sub_803A76A  ; XREF OUT: 0x0803A76A:sub_803A76A
loc_803CA3E:
  ; XREF IN: 0x0803C9EE(Code_Near_Jump)
  0803CA3E  05B0              ADD     SP, SP, #0x14
  0803CA40  30BD              POP     {R4,R5,PC}
