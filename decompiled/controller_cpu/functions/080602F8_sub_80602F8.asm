; ============================================================================
; Function: sub_80602F8
; Address:  0x080602F8 - 0x08060312 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x08060010 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_80602F8:
  ; XREF IN: 0x08060010(Code_Near_Call)
  080602F8  10B5              PUSH    {R4,LR}
  080602FA  1C46              MOV     R4, R3
  080602FC  1022              MOVS    R2, #0x10
  080602FE  2270              STRB    R2, [R4]
  08060300  0823              MOVS    R3, #8
  08060302  0FF21002          ADR.W   R2, unk_8060314  ; XREF OUT: 0x08060314:unk_8060314
  08060306  00F015FD          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  0806030A  FF28              CMP     R0, #0xFF
  0806030C  18BF              IT NE
  0806030E  6070              STRBNE  R0, [R4,#1]
  08060310  10BD              POP     {R4,PC}
