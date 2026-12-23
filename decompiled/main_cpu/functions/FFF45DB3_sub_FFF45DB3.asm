; ============================================================================
; Function: sub_FFF45DB3
; Address:  0xFFF45DB3 - 0xFFF45DBC (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EDFA (sub_FFF4EDE1) [Code_Near_Call]
; ============================================================================

sub_FFF45DB3:
  ; XREF IN: 0xFFF4EDFA(Code_Near_Call)
  FFF45DB3  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45DB9  F057              bset    #7, [r5].b
  FFF45DBB  02                rts
