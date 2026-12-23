; ============================================================================
; Function: sub_ED86
; Address:  0x0000ED86 - 0x0000ED8F (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E4F4 (sub_E4DE) [Code_Near_Call]
; ============================================================================

sub_ED86:
  ; XREF IN: 0x0000E4F4(Code_Near_Call)
  0000ED86  F5310800002C13    or      #800h, *(#word_5826)  ; XREF OUT: 0x00005826:word_5826
  0000ED8D  4804              ret
