; ============================================================================
; Function: sub_8060D1E
; Address:  0x08060D1E - 0x08060D34 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FED0 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060D1E:
  ; XREF IN: 0x0805FED0(Code_Near_Call)
  08060D1E  10B5              PUSH    {R4,LR}
  08060D20  1446              MOV     R4, R2
  08060D22  0223              MOVS    R3, #2
  08060D24  0FF28852          ADR.W   R2, unk_80612B0  ; XREF OUT: 0x080612B0:unk_80612B0
  08060D28  00F004F8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060D2C  FF28              CMP     R0, #0xFF
  08060D2E  18BF              IT NE
  08060D30  6070              STRBNE  R0, [R4,#1]
  08060D32  10BD              POP     {R4,PC}
