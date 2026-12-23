; ============================================================================
; Function: sub_8060664
; Address:  0x08060664 - 0x0806067E (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x080600C6 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_8060664:
  ; XREF IN: 0x080600C6(Code_Near_Call)
  08060664  10B5              PUSH    {R4,LR}
  08060666  1C46              MOV     R4, R3
  08060668  1B22              MOVS    R2, #0x1B
  0806066A  2270              STRB    R2, [R4]
  0806066C  0523              MOVS    R3, #5
  0806066E  0FF6A802          ADR.W   R2, unk_8060F18  ; XREF OUT: 0x08060F18:unk_8060F18
  08060672  00F05FFB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060676  FF28              CMP     R0, #0xFF
  08060678  18BF              IT NE
  0806067A  6070              STRBNE  R0, [R4,#1]
  0806067C  10BD              POP     {R4,PC}
