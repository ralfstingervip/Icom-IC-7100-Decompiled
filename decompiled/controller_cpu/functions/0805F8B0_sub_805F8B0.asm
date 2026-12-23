; ============================================================================
; Function: sub_805F8B0
; Address:  0x0805F8B0 - 0x0805F8E2 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0x08040672 (sub_804054E) [Code_Near_Call]
; Callees (2):
;   -> 0x0805E284 (sub_805E284) [Code_Near_Call]
;   -> 0x0803A7F6 (sub_803A7F6) [Code_Near_Call]
; ============================================================================

sub_805F8B0:
  ; XREF IN: 0x08040672(Code_Near_Call), 0x0804094C(Data_Offset)
  0805F8B0  80B5              PUSH    {R7,LR}
  0805F8B2  FEF7E7FC          BL      sub_805E284  ; XREF OUT: 0x0805E284:sub_805E284
  0805F8B6  1820              MOVS    R0, #0x18
  0805F8B8  8DF80000          STRB.W  R0, [SP,#8+var_8]
  0805F8BC  5A20              MOVS    R0, #0x5A ; 'Z'
  0805F8BE  8DF80100          STRB.W  R0, [SP,#8+var_7]
  0805F8C2  9820              MOVS    R0, #0x98
  0805F8C4  8DF80200          STRB.W  R0, [SP,#8+var_6]
  0805F8C8  0720              MOVS    R0, #7
  0805F8CA  8DF80300          STRB.W  R0, [SP,#8+var_5]
  0805F8CE  0023              MOVS    R3, #0
  0805F8D0  DFF88005          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x0805FE54:off_805FE54, 0x20001044:unk_20001044
  0805F8D4  90F81F23          LDRB.W  R2, [R0,#(byte_20001363 - 0x20001044)]  ; XREF OUT: 0x20001363:byte_20001363
  0805F8D8  0021              MOVS    R1, #0
  0805F8DA  00A8              ADD     R0, SP, #8+var_8
  0805F8DC  DAF78BFF          BL      sub_803A7F6  ; XREF OUT: 0x0803A7F6:sub_803A7F6
  0805F8E0  01BD              POP     {R0,PC}
