; ============================================================================
; Function: sub_FFF45DCA
; Address:  0xFFF45DCA - 0xFFF45DD3 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF43F79 (sub_FFF43F71) [Code_Near_Call]
;   <- 0xFFF44068 (sub_FFF43FC3) [Code_Near_Call]
; ============================================================================

sub_FFF45DCA:
  ; XREF IN: 0xFFF43F79(Code_Near_Call), 0xFFF44068(Code_Near_Call)
  FFF45DCA  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45DD0  F05E              bclr    #6, [r5].b
  FFF45DD2  02                rts
