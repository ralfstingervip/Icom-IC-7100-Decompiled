; ============================================================================
; Function: sub_ED7D
; Address:  0x0000ED7D - 0x0000ED86 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E3C2 (sub_E36F) [Code_Near_Call]
; ============================================================================

sub_ED7D:
  ; XREF IN: 0x0000E3C2(Code_Near_Call)
  0000ED7D  F5312000002C13    or      #2000h, *(#word_5826)  ; XREF OUT: 0x00005826:word_5826
  0000ED84  4804              ret
