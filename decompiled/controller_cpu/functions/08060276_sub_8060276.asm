; ============================================================================
; Function: sub_8060276
; Address:  0x08060276 - 0x08060290 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FFCA (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060276:
  ; XREF IN: 0x0805FFCA(Code_Near_Call)
  08060276  10B5              PUSH    {R4,LR}
  08060278  1C46              MOV     R4, R3
  0806027A  0A22              MOVS    R2, #0xA
  0806027C  2270              STRB    R2, [R4]
  0806027E  0523              MOVS    R3, #5
  08060280  DFF84C29          LDR.W   R2, =unk_80668EC  ; XREF OUT: 0x08060BD0:off_8060BD0, 0x080668EC:unk_80668EC
  08060284  00F056FD          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060288  FF28              CMP     R0, #0xFF
  0806028A  18BF              IT NE
  0806028C  6070              STRBNE  R0, [R4,#1]
  0806028E  10BD              POP     {R4,PC}
