; ============================================================================
; Function: sub_FFF5A820
; Address:  0xFFF5A820 - 0xFFF5A82B (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D75E (sub_FFF4D72C) [Code_Near_Call]
;   <- 0xFFF578B6 (sub_FFF5785E) [Code_Near_Call]
; ============================================================================

sub_FFF5A820:
  ; XREF IN: 0xFFF4D75E(Code_Near_Call), 0xFFF578B6(Code_Near_Call)
  FFF5A820  FB2299FB0000      mov.l   #byte_FB99, r2  ; XREF OUT: 0x0000FB99:byte_FB99
  FFF5A826  6683              mov.l   #8, r3
  FFF5A828  7F8F              smovf
  FFF5A82A  02                rts
