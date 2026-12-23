; ============================================================================
; Function: sub_806067E
; Address:  0x0806067E - 0x08060698 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x080600D4 (sub_805FE70) [Code_Near_Call]
; Callees (1):
;   -> 0x08060D34 (sub_8060D34) [Code_Near_Call]
; ============================================================================

sub_806067E:
  ; XREF IN: 0x080600D4(Code_Near_Call)
  0806067E  10B5              PUSH    {R4,LR}
  08060680  1C46              MOV     R4, R3
  08060682  1922              MOVS    R2, #0x19
  08060684  2270              STRB    R2, [R4]
  08060686  0823              MOVS    R3, #8
  08060688  0FF6A802          ADR.W   R2, unk_8060F34  ; XREF OUT: 0x08060F34:unk_8060F34
  0806068C  00F052FB          BL      sub_8060D34  ; XREF OUT: 0x08060D34:sub_8060D34
  08060690  FF28              CMP     R0, #0xFF
  08060692  18BF              IT NE
  08060694  6070              STRBNE  R0, [R4,#1]
  08060696  10BD              POP     {R4,PC}
