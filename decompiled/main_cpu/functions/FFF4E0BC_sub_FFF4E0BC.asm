; ============================================================================
; Function: sub_FFF4E0BC
; Address:  0xFFF4E0BC - 0xFFF4E0D0 (size=20 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4ED52 (sub_FFF4ED2A) [Code_Near_Call]
;   <- 0xFFF4ED86 (sub_FFF4ED2A) [Code_Near_Call]
;   <- 0xFFF4FB33 (sub_FFF4FAE6) [Code_Near_Call]
;   <- 0xFFF4FB48 (sub_FFF4FAE6) [Code_Near_Call]
; ============================================================================

sub_FFF4E0BC:
  ; XREF IN: 0xFFF4ED52(Code_Near_Call), 0xFFF4ED86(Code_Near_Call), 0xFFF4FB33(Code_Near_Call), 0xFFF4FB48(Code_Near_Call)
  FFF4E0BC  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF4E0C2  5855              movu.b  [r5], r5
  FFF4E0C4  FB12DCD30000      mov.l   #byte_D3DC, r1  ; XREF OUT: 0x0000D3DC:byte_D3DC
  FFF4E0CA  751524            mul     #24h, r5 ; '$'
  FFF4E0CD  4B51              add     r5, r1
  FFF4E0CF  02                rts
