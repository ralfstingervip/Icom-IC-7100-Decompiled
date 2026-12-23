; ============================================================================
; Function: sub_8060370
; Address:  0x08060370 - 0x0806038A (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0806003A (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060370:
  ; XREF IN: 0x0806003A(Code_Near_Call)
  08060370  10B5              PUSH    {R4,LR}
  08060372  1C46              MOV     R4, R3
  08060374  0822              MOVS    R2, #8
  08060376  2270              STRB    R2, [R4]
  08060378  0823              MOVS    R3, #8
  0806037A  0FF60032          ADR.W   R2, unk_8060E7C  ; XREF OUT: 0x08060E7C:unk_8060E7C
  0806037E  00F0D9FC          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060382  FF28              CMP     R0, #0xFF
  08060384  18BF              IT NE
  08060386  6070              STRBNE  R0, [R4,#1]
  08060388  10BD              POP     {R4,PC}
