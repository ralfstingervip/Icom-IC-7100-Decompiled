; ============================================================================
; Function: sub_FFF53ED0
; Address:  0xFFF53ED0 - 0xFFF53EE0 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2B6B7 (sub_FFF2B535) [Code_Near_Call]
; ============================================================================

sub_FFF53ED0:
  ; XREF IN: 0xFFF2B6B7(Code_Near_Call)
  FFF53ED0  FB52ECEB0000      mov.l   #byte_EBEC, r5  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53ED6  F657F305          btst    #7, 5F3h[r5].b
  FFF53EDA  FCDB52            scgeu.l r5
  FFF53EDD  EF51              mov.l   r5, r1
  FFF53EDF  02                rts
