; ============================================================================
; Function: sub_80602AA
; Address:  0x080602AA - 0x080602C4 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FFE6 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80602AA:
  ; XREF IN: 0x0805FFE6(Code_Near_Call)
  080602AA  10B5              PUSH    {R4,LR}
  080602AC  1C46              MOV     R4, R3
  080602AE  0C22              MOVS    R2, #0xC
  080602B0  2270              STRB    R2, [R4]
  080602B2  0C23              MOVS    R3, #0xC
  080602B4  DFF82029          LDR.W   R2, =unk_8066938  ; XREF OUT: 0x08060BD8:off_8060BD8, 0x08066938:unk_8066938
  080602B8  00F03CFD          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080602BC  FF28              CMP     R0, #0xFF
  080602BE  18BF              IT NE
  080602C0  6070              STRBNE  R0, [R4,#1]
  080602C2  10BD              POP     {R4,PC}
