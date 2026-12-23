; ============================================================================
; Function: sub_80605D8
; Address:  0x080605D8 - 0x080605F2 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x08060080 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80605D8:
  ; XREF IN: 0x08060080(Code_Near_Call)
  080605D8  10B5              PUSH    {R4,LR}
  080605DA  1C46              MOV     R4, R3
  080605DC  1322              MOVS    R2, #0x13
  080605DE  2270              STRB    R2, [R4]
  080605E0  0523              MOVS    R3, #5
  080605E2  0FF6C002          ADR.W   R2, unk_8060EA4  ; XREF OUT: 0x08060EA4:unk_8060EA4
  080605E6  00F0A5FB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080605EA  FF28              CMP     R0, #0xFF
  080605EC  18BF              IT NE
  080605EE  6070              STRBNE  R0, [R4,#1]
  080605F0  10BD              POP     {R4,PC}
