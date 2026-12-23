; ============================================================================
; Function: sub_80606F6
; Address:  0x080606F6 - 0x08060710 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x080600FE (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80606F6:
  ; XREF IN: 0x080600FE(Code_Near_Call)
  080606F6  10B5              PUSH    {R4,LR}
  080606F8  1C46              MOV     R4, R3
  080606FA  2022              MOVS    R2, #0x20 ; ' '
  080606FC  2270              STRB    R2, [R4]
  080606FE  0523              MOVS    R3, #5
  08060700  0FF6A802          ADR.W   R2, unk_8060FAC  ; XREF OUT: 0x08060FAC:unk_8060FAC
  08060704  00F016FB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060708  FF28              CMP     R0, #0xFF
  0806070A  18BF              IT NE
  0806070C  6070              STRBNE  R0, [R4,#1]
  0806070E  10BD              POP     {R4,PC}
