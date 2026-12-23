; ============================================================================
; Function: sub_FFF62F91
; Address:  0xFFF62F91 - 0xFFF62F9E (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63A50 (sub_FFF639A5) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CE11: 'RIFF'
; ============================================================================

sub_FFF62F91:
  ; XREF IN: 0xFFF63A50(Code_Near_Call)
  FFF62F91  FB2211CEF9FF      mov.l   #aRiff, r2; "RIFF"  ; XREF OUT: 0xFFF9CE11:aRiff
  FFF62F97  66C3              mov.l   #0Ch, r3
  FFF62F99  7F8F              smovf
  FFF62F9B  66C1              mov.l   #0Ch, r1
  FFF62F9D  02                rts
