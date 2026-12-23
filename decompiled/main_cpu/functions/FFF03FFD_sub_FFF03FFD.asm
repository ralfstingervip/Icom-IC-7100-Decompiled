; ============================================================================
; Function: sub_FFF03FFD
; Address:  0xFFF03FFD - 0xFFF04002 (size=5 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF03FFD:
  ; XREF IN: 0xFFF7CFD8(Data_Offset)
  FFF03FFD  6611              mov.l   #1, r1
  FFF03FFF  38FD07            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
