; ============================================================================
; Function: sub_FFF45E18
; Address:  0xFFF45E18 - 0xFFF45E26 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43DEA (sub_FFF43DEA) [Code_Near_Call]
; ============================================================================

sub_FFF45E18:
  ; XREF IN: 0xFFF43DEA(Code_Near_Call)
  FFF45E18  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45E1E  F452              btst    #2, [r5].b
  FFF45E20  FCDB52            scgeu.l r5
  FFF45E23  EF51              mov.l   r5, r1
  FFF45E25  02                rts
