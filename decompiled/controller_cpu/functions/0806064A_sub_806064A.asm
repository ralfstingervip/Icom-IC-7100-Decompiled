; ============================================================================
; Function: sub_806064A
; Address:  0x0806064A - 0x08060664 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x080600B8 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_806064A:
  ; XREF IN: 0x080600B8(Code_Near_Call)
  0806064A  10B5              PUSH    {R4,LR}
  0806064C  1C46              MOV     R4, R3
  0806064E  1C22              MOVS    R2, #0x1C
  08060650  2270              STRB    R2, [R4]
  08060652  0423              MOVS    R3, #4
  08060654  0FF6AC02          ADR.W   R2, unk_8060F04  ; XREF OUT: 0x08060F04:unk_8060F04
  08060658  00F06CFB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  0806065C  FF28              CMP     R0, #0xFF
  0806065E  18BF              IT NE
  08060660  6070              STRBNE  R0, [R4,#1]
  08060662  10BD              POP     {R4,PC}
