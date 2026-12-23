; ============================================================================
; Function: sub_FFF38548
; Address:  0xFFF38548 - 0xFFF3854E (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4C53A (sub_FFF4C53A) [Code_Near_Jump]
; ============================================================================

sub_FFF38548:
  ; XREF IN: 0xFFF38566(Data_Offset)
  FFF38548  6611              mov.l   #1, r1
  FFF3854A  04F03F01          bra.a   sub_FFF4C53A  ; XREF OUT: 0xFFF4C53A:sub_FFF4C53A
