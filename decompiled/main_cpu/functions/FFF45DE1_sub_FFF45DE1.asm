; ============================================================================
; Function: sub_FFF45DE1
; Address:  0xFFF45DE1 - 0xFFF45DEA (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF43E54 (sub_FFF43DFA) [Code_Near_Call]
;   <- 0xFFF44199 (sub_FFF44187) [Code_Near_Call]
; ============================================================================

sub_FFF45DE1:
  ; XREF IN: 0xFFF43E54(Code_Near_Call), 0xFFF44199(Code_Near_Call)
  FFF45DE1  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45DE7  F05D              bclr    #5, [r5].b
  FFF45DE9  02                rts
