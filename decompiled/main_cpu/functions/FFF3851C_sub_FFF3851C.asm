; ============================================================================
; Function: sub_FFF3851C
; Address:  0xFFF3851C - 0xFFF38522 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4C433 (sub_FFF4C433) [Code_Near_Jump]
; ============================================================================

sub_FFF3851C:
  ; XREF IN: 0xFFF3853A(Data_Offset)
  FFF3851C  6611              mov.l   #1, r1
  FFF3851E  04153F01          bra.a   sub_FFF4C433  ; XREF OUT: 0xFFF4C433:sub_FFF4C433
