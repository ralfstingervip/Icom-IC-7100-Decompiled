; ============================================================================
; Function: sub_FFF044FE
; Address:  0xFFF044FE - 0xFFF04503 (size=5 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF044FE:
  ; XREF IN: 0xFFF7CFFC(Data_Offset)
  FFF044FE  6611              mov.l   #1, r1
  FFF04500  38FC02            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
