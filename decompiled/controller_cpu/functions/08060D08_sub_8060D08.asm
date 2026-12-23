; ============================================================================
; Function: sub_8060D08
; Address:  0x08060D08 - 0x08060D1E (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x0805FEC4 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060D08:
  ; XREF IN: 0x0805FEC4(Code_Near_Call)
  08060D08  10B5              PUSH    {R4,LR}
  08060D0A  1446              MOV     R4, R2
  08060D0C  0423              MOVS    R3, #4
  08060D0E  0FF28C52          ADR.W   R2, unk_806129C  ; XREF OUT: 0x0806129C:unk_806129C
  08060D12  00F00FF8          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060D16  FF28              CMP     R0, #0xFF
  08060D18  18BF              IT NE
  08060D1A  6070              STRBNE  R0, [R4,#1]
  08060D1C  10BD              POP     {R4,PC}
