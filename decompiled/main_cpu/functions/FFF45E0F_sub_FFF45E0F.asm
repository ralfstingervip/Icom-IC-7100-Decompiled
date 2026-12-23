; ============================================================================
; Function: sub_FFF45E0F
; Address:  0xFFF45E0F - 0xFFF45E18 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44219 (sub_FFF44211) [Code_Near_Call]
; ============================================================================

sub_FFF45E0F:
  ; XREF IN: 0xFFF44219(Code_Near_Call)
  FFF45E0F  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45E15  F05B              bclr    #3, [r5].b
  FFF45E17  02                rts
