; ============================================================================
; Function: sub_FFF45D9C
; Address:  0xFFF45D9C - 0xFFF45DAA (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43DFC (sub_FFF43DFA) [Code_Near_Call]
; ============================================================================

sub_FFF45D9C:
  ; XREF IN: 0xFFF43DFC(Code_Near_Call)
  FFF45D9C  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45DA2  F457              btst    #7, [r5].b
  FFF45DA4  FCDB52            scgeu.l r5
  FFF45DA7  EF51              mov.l   r5, r1
  FFF45DA9  02                rts
