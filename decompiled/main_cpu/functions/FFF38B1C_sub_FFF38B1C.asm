; ============================================================================
; Function: sub_FFF38B1C
; Address:  0xFFF38B1C - 0xFFF38B22 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF532AD (sub_FFF532AD) [Code_Near_Jump]
; ============================================================================

sub_FFF38B1C:
  ; XREF IN: 0xFFF38B3A(Data_Offset)
  FFF38B1C  6611              mov.l   #1, r1
  FFF38B1E  048FA701          bra.a   sub_FFF532AD  ; XREF OUT: 0xFFF532AD:sub_FFF532AD
