; ============================================================================
; Function: sub_FFF45DF8
; Address:  0xFFF45DF8 - 0xFFF45E01 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF441F5 (sub_FFF441E1) [Code_Near_Call]
; ============================================================================

sub_FFF45DF8:
  ; XREF IN: 0xFFF441F5(Code_Near_Call)
  FFF45DF8  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45DFE  F05C              bclr    #4, [r5].b
  FFF45E00  02                rts
