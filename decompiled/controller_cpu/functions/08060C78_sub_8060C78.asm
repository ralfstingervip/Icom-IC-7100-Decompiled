; ============================================================================
; Function: sub_8060C78
; Address:  0x08060C78 - 0x08060C8E (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FF18 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060C78:
  ; XREF IN: 0x0805FF18(Code_Near_Call)
  08060C78  10B5              PUSH    {R4,LR}
  08060C7A  1446              MOV     R4, R2
  08060C7C  1823              MOVS    R3, #0x18
  08060C7E  0FF2FC42          ADR.W   R2, unk_806117C  ; XREF OUT: 0x0806117C:unk_806117C
  08060C82  00F057F8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060C86  FF28              CMP     R0, #0xFF
  08060C88  18BF              IT NE
  08060C8A  6070              STRBNE  R0, [R4,#1]
  08060C8C  10BD              POP     {R4,PC}
