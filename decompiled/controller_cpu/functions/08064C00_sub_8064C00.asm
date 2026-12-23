; ============================================================================
; Function: sub_8064C00
; Address:  0x08064C00 - 0x08064C24 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x080643A2 (sub_8064390) [Code_Near_Call]
; Callees (5):
;   -> 0x08001BDC (sub_8001BDC) [Code_Near_Call]
;   -> 0x080328C4 (sub_80328C4) [Code_Near_Call]
;   -> 0x08032440 (sub_8032440) [Code_Near_Call]
;   -> 0x0803217C (sub_803217C) [Code_Near_Call]
;   -> 0x08032918 (sub_8032918) [Code_Near_Jump]
; ============================================================================

sub_8064C00:
  ; XREF IN: 0x080643A2(Code_Near_Call)
  08064C00  80B5              PUSH    {R7,LR}
  08064C02  9CF7EBFF          BL      sub_8001BDC  ; XREF OUT: 0x08001BDC:sub_8001BDC
  08064C06  CDF75DFE          BL      sub_80328C4  ; XREF OUT: 0x080328C4:sub_80328C4
  08064C0A  CDF719FC          BL      sub_8032440  ; XREF OUT: 0x08032440:sub_8032440
  08064C0E  CDF7B5FA          BL      sub_803217C  ; XREF OUT: 0x0803217C:sub_803217C
  08064C12  0448              LDR     R0, =byte_20001E24  ; XREF OUT: 0x08064C24:off_8064C24, 0x20001E24:byte_20001E24
  08064C14  0021              MOVS    R1, #0
  08064C16  8173              STRB    R1, [R0,#(byte_20001E32 - 0x20001E24)]  ; XREF OUT: 0x20001E32:byte_20001E32
  08064C18  C173              STRB    R1, [R0,#(byte_20001E33 - 0x20001E24)]  ; XREF OUT: 0x20001E33:byte_20001E33
  08064C1A  0174              STRB    R1, [R0,#(byte_20001E34 - 0x20001E24)]  ; XREF OUT: 0x20001E34:byte_20001E34
  08064C1C  BDE80140          POP.W   {R0,LR}
  08064C20  CDF77ABE          B.W     sub_8032918  ; XREF OUT: 0x08032918:sub_8032918
