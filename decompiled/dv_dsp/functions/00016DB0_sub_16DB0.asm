; ============================================================================
; Function: sub_16DB0
; Address:  0x00016DB0 - 0x00016DBA (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0x00014299 (sub_14201) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B1B9 (sub_2B1B9) [Code_Near_Call]
; ============================================================================

sub_16DB0:
  ; XREF IN: 0x00014299(Code_Near_Call)
  00016DB0  4EFF              aadd    #-1, SP
  00016DB2  6C02B1B9          call    sub_2B1B9  ; XREF OUT: 0x0002B1B9:sub_2B1B9
  00016DB6  4E01              aadd    #1, SP
  00016DB8  4804              ret
