; ============================================================================
; Function: sub_FFF45471
; Address:  0xFFF45471 - 0xFFF4547F (size=14 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4469C (sub_FFF44688) [Code_Near_Call]
;   <- 0xFFF446CE (sub_FFF44688) [Code_Near_Call]
;   <- 0xFFF50579 (sub_FFF50579) [Code_Near_Call]
; ============================================================================

sub_FFF45471:
  ; XREF IN: 0xFFF4469C(Code_Near_Call), 0xFFF446CE(Code_Near_Call), 0xFFF50579(Code_Near_Call)
  FFF45471  FB52E0DB0000      mov.l   #byte_DBE0, r5  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF45477  F450              btst    #0, [r5].b
  FFF45479  FCDB52            scgeu.l r5
  FFF4547C  EF51              mov.l   r5, r1
  FFF4547E  02                rts
