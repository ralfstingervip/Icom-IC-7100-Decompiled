; ============================================================================
; Function: sub_8060356
; Address:  0x08060356 - 0x08060370 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0806002C (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060356:
  ; XREF IN: 0x0806002C(Code_Near_Call)
  08060356  10B5              PUSH    {R4,LR}
  08060358  1C46              MOV     R4, R3
  0806035A  0922              MOVS    R2, #9
  0806035C  2270              STRB    R2, [R4]
  0806035E  0823              MOVS    R3, #8
  08060360  0FF61832          ADR.W   R2, unk_8060E7C  ; XREF OUT: 0x08060E7C:unk_8060E7C
  08060364  00F0E6FC          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060368  FF28              CMP     R0, #0xFF
  0806036A  18BF              IT NE
  0806036C  6070              STRBNE  R0, [R4,#1]
  0806036E  10BD              POP     {R4,PC}
