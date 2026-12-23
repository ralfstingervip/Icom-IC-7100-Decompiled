; ============================================================================
; Function: sub_FFF0C1B1
; Address:  0xFFF0C1B1 - 0xFFF0C1C0 (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0CE27 (sub_FFF0CE27) [Code_Near_Call]
;   <- 0xFFF2695A (sub_FFF26956) [Code_Near_Call]
; ============================================================================

sub_FFF0C1B1:
  ; XREF IN: 0xFFF0CE27(Code_Near_Call), 0xFFF2695A(Code_Near_Call)
  FFF0C1B1  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C1B7  F55211            btst    #2, 11h[r5].b
  FFF0C1BA  FCDB52            scgeu.l r5
  FFF0C1BD  EF51              mov.l   r5, r1
  FFF0C1BF  02                rts
