; ============================================================================
; Function: sub_80603A4
; Address:  0x080603A4 - 0x080603BE (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x08060056 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80603A4:
  ; XREF IN: 0x08060056(Code_Near_Call)
  080603A4  10B5              PUSH    {R4,LR}
  080603A6  1C46              MOV     R4, R3
  080603A8  1522              MOVS    R2, #0x15
  080603AA  2270              STRB    R2, [R4]
  080603AC  0523              MOVS    R3, #5
  080603AE  DFF83C28          LDR.W   R2, =unk_8066A18  ; XREF OUT: 0x08060BEC:off_8060BEC, 0x08066A18:unk_8066A18
  080603B2  00F0BFFC          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080603B6  FF28              CMP     R0, #0xFF
  080603B8  18BF              IT NE
  080603BA  6070              STRBNE  R0, [R4,#1]
  080603BC  10BD              POP     {R4,PC}
