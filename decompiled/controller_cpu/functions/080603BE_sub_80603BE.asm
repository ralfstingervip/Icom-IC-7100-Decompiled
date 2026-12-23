; ============================================================================
; Function: sub_80603BE
; Address:  0x080603BE - 0x080603D8 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x08060064 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80603BE:
  ; XREF IN: 0x08060064(Code_Near_Call)
  080603BE  10B5              PUSH    {R4,LR}
  080603C0  1C46              MOV     R4, R3
  080603C2  1622              MOVS    R2, #0x16
  080603C4  2270              STRB    R2, [R4]
  080603C6  0523              MOVS    R3, #5
  080603C8  DFF82428          LDR.W   R2, =unk_8066A34  ; XREF OUT: 0x08060BF0:off_8060BF0, 0x08066A34:unk_8066A34
  080603CC  00F0B2FC          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080603D0  FF28              CMP     R0, #0xFF
  080603D2  18BF              IT NE
  080603D4  6070              STRBNE  R0, [R4,#1]
  080603D6  10BD              POP     {R4,PC}
