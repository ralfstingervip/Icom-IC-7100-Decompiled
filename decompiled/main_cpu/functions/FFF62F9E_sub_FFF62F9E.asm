; ============================================================================
; Function: sub_FFF62F9E
; Address:  0xFFF62F9E - 0xFFF62FAB (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63A6A (sub_FFF639A5) [Code_Near_Call]
; ============================================================================

sub_FFF62F9E:
  ; XREF IN: 0xFFF63A6A(Code_Near_Call)
  FFF62F9E  FB221DCEF9FF      mov.l   #(aWavedata+4), r2; "data"  ; XREF OUT: 0xFFF9CE1D
  FFF62FA4  6683              mov.l   #8, r3
  FFF62FA6  7F8F              smovf
  FFF62FA8  6681              mov.l   #8, r1
  FFF62FAA  02                rts
