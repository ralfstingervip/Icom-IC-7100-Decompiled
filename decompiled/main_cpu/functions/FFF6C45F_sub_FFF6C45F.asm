; ============================================================================
; Function: sub_FFF6C45F
; Address:  0xFFF6C45F - 0xFFF6C46E (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C74B (sub_FFF6C663) [Code_Near_Call]
; ============================================================================

sub_FFF6C45F:
  ; XREF IN: 0xFFF6C74B(Code_Near_Call)
  FFF6C45F  5B22              movu.b  r2, r2
  FFF6C461  EF15              mov.l   r1, r5
  FFF6C463  6601              mov.l   #0, r1
  FFF6C465  6112              cmp     #1, r2
  FFF6C467  1E                bne.s   loc_FFF6C46D  ; XREF OUT: 0xFFF6C46D:loc_FFF6C46D
  FFF6C468  F8542A            mov.b   #2Ah, [r5] ; '*'
  FFF6C46B  6611              mov.l   #1, r1
loc_FFF6C46D:
  ; XREF IN: 0xFFF6C467(Code_Near_Jump)
  FFF6C46D  02                rts
