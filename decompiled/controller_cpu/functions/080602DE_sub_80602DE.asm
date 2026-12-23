; ============================================================================
; Function: sub_80602DE
; Address:  0x080602DE - 0x080602F8 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x08060002 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80602DE:
  ; XREF IN: 0x08060002(Code_Near_Call)
  080602DE  10B5              PUSH    {R4,LR}
  080602E0  1C46              MOV     R4, R3
  080602E2  0F22              MOVS    R2, #0xF
  080602E4  2270              STRB    R2, [R4]
  080602E6  0823              MOVS    R3, #8
  080602E8  DFF8F428          LDR.W   R2, =unk_8066990  ; XREF OUT: 0x08060BE0:off_8060BE0, 0x08066990:unk_8066990
  080602EC  00F022FD          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  080602F0  FF28              CMP     R0, #0xFF
  080602F2  18BF              IT NE
  080602F4  6070              STRBNE  R0, [R4,#1]
  080602F6  10BD              POP     {R4,PC}
