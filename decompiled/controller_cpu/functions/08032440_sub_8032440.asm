; ============================================================================
; Function: sub_8032440
; Address:  0x08032440 - 0x08032456 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x08064C0A (sub_8064C00) [Code_Near_Call]
; Callees (1):
;   -> 0x08001E3E (sub_8001E3E) [Code_Near_Call]
; ============================================================================

sub_8032440:
  ; XREF IN: 0x08064C0A(Code_Near_Call)
  08032440  80B5              PUSH    {R7,LR}
  08032442  3248              LDR     R0, =GPIOB_CRL  ; XREF OUT: 0x0803250C:off_803250C, 0x40010C00:GPIOB_CRL
  08032444  CFF7FBFC          BL      sub_8001E3E  ; XREF OUT: 0x08001E3E:sub_8001E3E
  08032448  0012              ASRS    R0, R0, #8
  0803244A  3149              LDR     R1, =byte_20001F2C  ; XREF OUT: 0x08032510:off_8032510, 0x20001F2C:byte_20001F2C
  0803244C  0870              STRB    R0, [R1]  ; XREF OUT: 0x20001F2C:byte_20001F2C
  0803244E  4870              STRB    R0, [R1,#(byte_20001F2D - 0x20001F2C)]  ; XREF OUT: 0x20001F2D:byte_20001F2D
  08032450  0020              MOVS    R0, #0
  08032452  0871              STRB    R0, [R1,#(byte_20001F30 - 0x20001F2C)]  ; XREF OUT: 0x20001F30:byte_20001F30
  08032454  01BD              POP     {R0,PC}
