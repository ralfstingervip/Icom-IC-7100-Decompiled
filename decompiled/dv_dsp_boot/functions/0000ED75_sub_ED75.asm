; ============================================================================
; Function: sub_ED75
; Address:  0x0000ED75 - 0x0000ED7D (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E552 (sub_E51A) [Code_Near_Call]
; ============================================================================

sub_ED75:
  ; XREF IN: 0x0000E552(Code_Near_Call)
  0000ED75  E63101002C12      mov     #1, *(#word_5824)  ; XREF OUT: 0x00005824:word_5824
  0000ED7B  4804              ret
