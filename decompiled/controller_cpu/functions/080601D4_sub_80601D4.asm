; ============================================================================
; Function: sub_80601D4
; Address:  0x080601D4 - 0x080601EE (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FF92 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80601D4:
  ; XREF IN: 0x0805FF92(Code_Near_Call)
  080601D4  10B5              PUSH    {R4,LR}
  080601D6  1C46              MOV     R4, R3
  080601D8  0322              MOVS    R2, #3
  080601DA  2270              STRB    R2, [R4]
  080601DC  1123              MOVS    R3, #0x11
  080601DE  DFF8D429          LDR.W   R2, =unk_80667D8  ; XREF OUT: 0x08060BB4:off_8060BB4, 0x080667D8:unk_80667D8
  080601E2  00F0A7FD          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080601E6  FF28              CMP     R0, #0xFF
  080601E8  18BF              IT NE
  080601EA  6070              STRBNE  R0, [R4,#1]
  080601EC  10BD              POP     {R4,PC}
