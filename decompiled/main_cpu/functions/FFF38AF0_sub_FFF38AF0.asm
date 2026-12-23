; ============================================================================
; Function: sub_FFF38AF0
; Address:  0xFFF38AF0 - 0xFFF38AF6 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF569C3 (sub_FFF569C3) [Code_Near_Jump]
; ============================================================================

sub_FFF38AF0:
  ; XREF IN: 0xFFF38B0E(Data_Offset)
  FFF38AF0  6611              mov.l   #1, r1
  FFF38AF2  04D1DE01          bra.a   sub_FFF569C3  ; XREF OUT: 0xFFF569C3:sub_FFF569C3
