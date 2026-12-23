; ============================================================================
; Function: sub_FFF45DD3
; Address:  0xFFF45DD3 - 0xFFF45DE1 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44187 (sub_FFF44187) [Code_Near_Call]
; ============================================================================

sub_FFF45DD3:
  ; XREF IN: 0xFFF44187(Code_Near_Call)
  FFF45DD3  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45DD9  F455              btst    #5, [r5].b
  FFF45DDB  FCDB52            scgeu.l r5
  FFF45DDE  EF51              mov.l   r5, r1
  FFF45DE0  02                rts
