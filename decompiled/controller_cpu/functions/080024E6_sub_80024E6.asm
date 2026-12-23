; ============================================================================
; Function: sub_80024E6
; Address:  0x080024E6 - 0x080024F4 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0x080024DE (sub_80024CC) [Code_Near_Call]
; Callees (1):
;   -> 0x080024F8 (sub_80024F8) [Code_Near_Call]
; ============================================================================

sub_80024E6:
  ; XREF IN: 0x080024DE(Code_Near_Call)
  080024E6  00F001B8          B.W     loc_80024EC  ; XREF OUT: 0x080024EC:loc_80024EC
loc_80024EC:
  ; XREF IN: 0x080024E6(Code_Near_Jump)
  080024EC  0746              MOV     R7, R0
  080024EE  3846              MOV     R0, R7
  080024F0  00F002F8          BL      sub_80024F8  ; XREF OUT: 0x080024F8:sub_80024F8
