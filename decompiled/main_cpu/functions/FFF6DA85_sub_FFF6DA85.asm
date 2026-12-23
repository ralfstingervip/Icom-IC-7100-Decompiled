; ============================================================================
; Function: sub_FFF6DA85
; Address:  0xFFF6DA85 - 0xFFF6DA93 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A6F1 (sub_FFF4A675) [Code_Near_Call]
; ============================================================================

sub_FFF6DA85:
  ; XREF IN: 0xFFF4A6F1(Code_Near_Call)
  FFF6DA85  EF12              mov.l   r1, r2
  FFF6DA87  FB1201210100      mov.l   #byte_12101, r1  ; XREF OUT: 0x00012101:byte_12101
  FFF6DA8D  754342            mov.l   #42h, r3 ; 'B'
  FFF6DA90  7F8F              smovf
  FFF6DA92  02                rts
