; ============================================================================
; Function: sub_FFF454F7
; Address:  0xFFF454F7 - 0xFFF45506 (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF43F4A (sub_FFF43F71) [Code_Near_Call]
;   <- 0xFFF441A5 (sub_FFF44187) [Code_Near_Call]
; ============================================================================

sub_FFF454F7:
  ; XREF IN: 0xFFF43F4A(Code_Near_Call), 0xFFF441A5(Code_Near_Call)
  FFF454F7  FB52E2DB0000      mov.l   #byte_DBE2, r5  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF454FD  F55329            btst    #3, 29h[r5].b
  FFF45500  FCDB52            scgeu.l r5
  FFF45503  EF51              mov.l   r5, r1
  FFF45505  02                rts
