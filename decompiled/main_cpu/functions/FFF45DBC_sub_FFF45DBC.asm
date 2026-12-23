; ============================================================================
; Function: sub_FFF45DBC
; Address:  0xFFF45DBC - 0xFFF45DCA (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43F71 (sub_FFF43F71) [Code_Near_Call]
; ============================================================================

sub_FFF45DBC:
  ; XREF IN: 0xFFF43F71(Code_Near_Call)
  FFF45DBC  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45DC2  F456              btst    #6, [r5].b
  FFF45DC4  FCDB52            scgeu.l r5
  FFF45DC7  EF51              mov.l   r5, r1
  FFF45DC9  02                rts
