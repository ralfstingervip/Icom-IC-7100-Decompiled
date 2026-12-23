; ============================================================================
; Function: sub_80606DC
; Address:  0x080606DC - 0x080606F6 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x080600F0 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80606DC:
  ; XREF IN: 0x080600F0(Code_Near_Call)
  080606DC  10B5              PUSH    {R4,LR}
  080606DE  1C46              MOV     R4, R3
  080606E0  1F22              MOVS    R2, #0x1F
  080606E2  2270              STRB    R2, [R4]
  080606E4  0423              MOVS    R3, #4
  080606E6  0FF61C02          ADR.W   R2, unk_8060F04  ; XREF OUT: 0x08060F04:unk_8060F04
  080606EA  00F023FB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080606EE  FF28              CMP     R0, #0xFF
  080606F0  18BF              IT NE
  080606F2  6070              STRBNE  R0, [R4,#1]
  080606F4  10BD              POP     {R4,PC}
