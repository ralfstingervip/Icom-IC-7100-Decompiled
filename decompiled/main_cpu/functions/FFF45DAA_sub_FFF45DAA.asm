; ============================================================================
; Function: sub_FFF45DAA
; Address:  0xFFF45DAA - 0xFFF45DB3 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43E05 (sub_FFF43DFA) [Code_Near_Call]
; ============================================================================

sub_FFF45DAA:
  ; XREF IN: 0xFFF43E05(Code_Near_Call)
  FFF45DAA  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45DB0  F05F              bclr    #7, [r5].b
  FFF45DB2  02                rts
