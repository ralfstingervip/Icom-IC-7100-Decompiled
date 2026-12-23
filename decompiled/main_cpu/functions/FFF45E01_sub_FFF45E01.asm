; ============================================================================
; Function: sub_FFF45E01
; Address:  0xFFF45E01 - 0xFFF45E0F (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44211 (sub_FFF44211) [Code_Near_Call]
; ============================================================================

sub_FFF45E01:
  ; XREF IN: 0xFFF44211(Code_Near_Call)
  FFF45E01  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45E07  F453              btst    #3, [r5].b
  FFF45E09  FCDB52            scgeu.l r5
  FFF45E0C  EF51              mov.l   r5, r1
  FFF45E0E  02                rts
