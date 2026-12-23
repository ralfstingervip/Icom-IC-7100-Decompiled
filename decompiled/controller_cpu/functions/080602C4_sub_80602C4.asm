; ============================================================================
; Function: sub_80602C4
; Address:  0x080602C4 - 0x080602DE (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FFF4 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80602C4:
  ; XREF IN: 0x0805FFF4(Code_Near_Call)
  080602C4  10B5              PUSH    {R4,LR}
  080602C6  1C46              MOV     R4, R3
  080602C8  0D22              MOVS    R2, #0xD
  080602CA  2270              STRB    R2, [R4]
  080602CC  0523              MOVS    R3, #5
  080602CE  DFF80C29          LDR.W   R2, =unk_8066974  ; XREF OUT: 0x08060BDC:off_8060BDC, 0x08066974:unk_8066974
  080602D2  00F02FFD          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080602D6  FF28              CMP     R0, #0xFF
  080602D8  18BF              IT NE
  080602DA  6070              STRBNE  R0, [R4,#1]
  080602DC  10BD              POP     {R4,PC}
