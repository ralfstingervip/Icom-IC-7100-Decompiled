; ============================================================================
; Function: sub_FFF3B095
; Address:  0xFFF3B095 - 0xFFF3B09B (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF14568 (sub_FFF14568) [Code_Near_Jump]
; ============================================================================

sub_FFF3B095:
  ; XREF IN: 0xFFF86208(Data_Offset)
  FFF3B095  6611              mov.l   #1, r1
  FFF3B097  04D194FD          bra.a   sub_FFF14568  ; XREF OUT: 0xFFF14568:sub_FFF14568
