; ============================================================================
; Function: sub_FFF6C46E
; Address:  0xFFF6C46E - 0xFFF6C47D (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C760 (sub_FFF6C663) [Code_Near_Call]
; ============================================================================

sub_FFF6C46E:
  ; XREF IN: 0xFFF6C760(Code_Near_Call)
  FFF6C46E  5B22              movu.b  r2, r2
  FFF6C470  EF15              mov.l   r1, r5
  FFF6C472  6601              mov.l   #0, r1
  FFF6C474  6112              cmp     #1, r2
  FFF6C476  1E                bne.s   loc_FFF6C47C  ; XREF OUT: 0xFFF6C47C:loc_FFF6C47C
  FFF6C477  F8542A            mov.b   #2Ah, [r5] ; '*'
  FFF6C47A  6611              mov.l   #1, r1
loc_FFF6C47C:
  ; XREF IN: 0xFFF6C476(Code_Near_Jump)
  FFF6C47C  02                rts
