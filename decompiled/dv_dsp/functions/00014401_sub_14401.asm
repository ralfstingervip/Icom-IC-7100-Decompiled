; ============================================================================
; Function: sub_14401
; Address:  0x00014401 - 0x00014409 (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0x0001227F (sub_1226F) [Code_Near_Call]
;   <- 0x0001595D (sub_157E1) [Code_Near_Call]
; ============================================================================

sub_14401:
  ; XREF IN: 0x0001227F(Code_Near_Call), 0x0001595D(Code_Near_Call)
  00014401  E63100002DF7      mov     #0, *(#word_5BEE)  ; XREF OUT: 0x00005BEE:word_5BEE
  00014407  4804              ret
