; ============================================================================
; Function: sub_8060C62
; Address:  0x08060C62 - 0x08060C78 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FF0C (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060C62:
  ; XREF IN: 0x0805FF0C(Code_Near_Call)
  08060C62  10B5              PUSH    {R4,LR}
  08060C64  1446              MOV     R4, R2
  08060C66  1023              MOVS    R3, #0x10
  08060C68  0FF2C042          ADR.W   R2, unk_806112C  ; XREF OUT: 0x0806112C:unk_806112C
  08060C6C  00F062F8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060C70  FF28              CMP     R0, #0xFF
  08060C72  18BF              IT NE
  08060C74  6070              STRBNE  R0, [R4,#1]
  08060C76  10BD              POP     {R4,PC}
