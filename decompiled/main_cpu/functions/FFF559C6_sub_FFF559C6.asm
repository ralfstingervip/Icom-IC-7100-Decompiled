; ============================================================================
; Function: sub_FFF559C6
; Address:  0xFFF559C6 - 0xFFF559D5 (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2B748 (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B76F (sub_FFF2B535) [Code_Near_Call]
; ============================================================================

sub_FFF559C6:
  ; XREF IN: 0xFFF2B748(Code_Near_Call), 0xFFF2B76F(Code_Near_Call)
  FFF559C6  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF559CC  F55766            btst    #7, 66h[r5].b
  FFF559CF  FCDB52            scgeu.l r5
  FFF559D2  EF51              mov.l   r5, r1
  FFF559D4  02                rts
