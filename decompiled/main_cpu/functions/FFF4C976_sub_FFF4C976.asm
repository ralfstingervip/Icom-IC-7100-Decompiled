; ============================================================================
; Function: sub_FFF4C976
; Address:  0xFFF4C976 - 0xFFF4C985 (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4CD63 (sub_FFF4CD1B) [Code_Near_Call]
;   <- 0xFFF4CE15 (sub_FFF4CDCD) [Code_Near_Call]
; ============================================================================

sub_FFF4C976:
  ; XREF IN: 0xFFF4CD63(Code_Near_Call), 0xFFF4CE15(Code_Near_Call)
  FFF4C976  FB52D6E60000      mov.l   #byte_E6D6, r5  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4C97C  F55702            btst    #7, 2[r5].b
  FFF4C97F  FCDB52            scgeu.l r5
  FFF4C982  EF51              mov.l   r5, r1
  FFF4C984  02                rts
