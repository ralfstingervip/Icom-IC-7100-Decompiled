; ============================================================================
; Function: sub_28383
; Address:  0x00028383 - 0x0002839E (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0x0002AED6 (sub_2AEBF) [Code_Near_Call]
; Callees (1):
;   -> 0x0002400E (sub_2400E) [Code_Near_Call]
; ============================================================================

sub_28383:
  ; XREF IN: 0x0002AED6(Code_Near_Call)
  00028383  4EFF              aadd    #-1, SP
  00028385  3C00              mov     #0, AC0
  00028387  65B4              bcc     loc_28394, T0 <= #0  ; XREF OUT: 0x00028394:loc_28394
  00028389  7C000194          sub     #1, T0, AR1
  0002838D  529C              mov     AR1, CSR
  0002838F  4800              rpt     CSR
  00028391  D60300            add     *AR0+, AC0
loc_28394:
  ; XREF IN: 0x00028387(Code_Near_Jump)
  00028394  6C02400E          call    sub_2400E  ; XREF OUT: 0x0002400E:sub_2400E
  00028398  2204              mov     AC0, T0
  0002839A  4E01              aadd    #1, SP
  0002839C  4804              ret
