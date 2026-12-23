; ============================================================================
; Function: sub_FFF45DEA
; Address:  0xFFF45DEA - 0xFFF45DF8 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF441E1 (sub_FFF441E1) [Code_Near_Call]
; ============================================================================

sub_FFF45DEA:
  ; XREF IN: 0xFFF441E1(Code_Near_Call)
  FFF45DEA  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45DF0  F454              btst    #4, [r5].b
  FFF45DF2  FCDB52            scgeu.l r5
  FFF45DF5  EF51              mov.l   r5, r1
  FFF45DF7  02                rts
