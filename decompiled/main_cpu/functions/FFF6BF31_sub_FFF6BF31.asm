; ============================================================================
; Function: sub_FFF6BF31
; Address:  0xFFF6BF31 - 0xFFF6BF49 (size=24 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF33C5D (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF33DCE (sub_FFF33C9F) [Code_Near_Call]
;   <- 0xFFF33DE9 (sub_FFF33C9F) [Code_Near_Call]
; ============================================================================

sub_FFF6BF31:
  ; XREF IN: 0xFFF33C5D(Code_Near_Call), 0xFFF33DCE(Code_Near_Call), 0xFFF33DE9(Code_Near_Call)
  FFF6BF31  EC15              mov.l   [r1], r5
  FFF6BF33  7605803E          cmp     #3E80h, r5
  FFF6BF37  2211              bgeu.b  loc_FFF6BF48  ; XREF OUT: 0xFFF6BF48:loc_FFF6BF48
  FFF6BF39  EC24              mov.l   [r2], r4
  FFF6BF3B  F81A803E          mov.l   #3E80h, [r1]
  FFF6BF3F  7614803E          mul     #3E80h, r4
  FFF6BF43  FC2754            divu    r5, r4
  FFF6BF46  E324              mov.l   r4, [r2]
loc_FFF6BF48:
  ; XREF IN: 0xFFF6BF37(Code_Near_Jump)
  FFF6BF48  02                rts
