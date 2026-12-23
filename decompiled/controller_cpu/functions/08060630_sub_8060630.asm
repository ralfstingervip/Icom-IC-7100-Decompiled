; ============================================================================
; Function: sub_8060630
; Address:  0x08060630 - 0x0806064A (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x080600AA (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060630:
  ; XREF IN: 0x080600AA(Code_Near_Call)
  08060630  10B5              PUSH    {R4,LR}
  08060632  1C46              MOV     R4, R3
  08060634  1822              MOVS    R2, #0x18
  08060636  2270              STRB    R2, [R4]
  08060638  0523              MOVS    R3, #5
  0806063A  0FF6AC02          ADR.W   R2, unk_8060EE8  ; XREF OUT: 0x08060EE8:unk_8060EE8
  0806063E  00F079FB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060642  FF28              CMP     R0, #0xFF
  08060644  18BF              IT NE
  08060646  6070              STRBNE  R0, [R4,#1]
  08060648  10BD              POP     {R4,PC}
