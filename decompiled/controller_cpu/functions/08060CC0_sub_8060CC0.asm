; ============================================================================
; Function: sub_8060CC0
; Address:  0x08060CC0 - 0x08060CD6 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FF30 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060CC0:
  ; XREF IN: 0x0805FF30(Code_Near_Call)
  08060CC0  10B5              PUSH    {R4,LR}
  08060CC2  1446              MOV     R4, R2
  08060CC4  0523              MOVS    R3, #5
  08060CC6  0FF2A052          ADR.W   R2, unk_8061268  ; XREF OUT: 0x08061268:unk_8061268
  08060CCA  00F033F8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060CCE  FF28              CMP     R0, #0xFF
  08060CD0  18BF              IT NE
  08060CD2  6070              STRBNE  R0, [R4,#1]
  08060CD4  10BD              POP     {R4,PC}
