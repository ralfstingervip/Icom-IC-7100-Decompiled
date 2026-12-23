; ============================================================================
; Function: sub_FFF6DA77
; Address:  0xFFF6DA77 - 0xFFF6DA85 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF465EB (sub_FFF4655C) [Code_Near_Call]
; ============================================================================

sub_FFF6DA77:
  ; XREF IN: 0xFFF465EB(Code_Near_Call)
  FFF6DA77  EF12              mov.l   r1, r2
  FFF6DA79  FB12ED200100      mov.l   #byte_120ED, r1  ; XREF OUT: 0x000120ED:byte_120ED
  FFF6DA7F  754314            mov.l   #14h, r3
  FFF6DA82  7F8F              smovf
  FFF6DA84  02                rts
