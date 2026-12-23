; ============================================================================
; Function: sub_8060C4C
; Address:  0x08060C4C - 0x08060C62 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FF00 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060C4C:
  ; XREF IN: 0x0805FF00(Code_Near_Call)
  08060C4C  10B5              PUSH    {R4,LR}
  08060C4E  1446              MOV     R4, R2
  08060C50  0823              MOVS    R3, #8
  08060C52  0FF2B042          ADR.W   R2, unk_8061104  ; XREF OUT: 0x08061104:unk_8061104
  08060C56  00F06DF8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060C5A  FF28              CMP     R0, #0xFF
  08060C5C  18BF              IT NE
  08060C5E  6070              STRBNE  R0, [R4,#1]
  08060C60  10BD              POP     {R4,PC}
