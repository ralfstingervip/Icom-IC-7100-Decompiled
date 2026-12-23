; ============================================================================
; Function: sub_100EC
; Address:  0x000100EC - 0x000100F3 (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0x00015B3B (sub_15A70) [Code_Near_Call]
; ============================================================================

sub_100EC:
  ; XREF IN: 0x00015B3B(Code_Near_Call)
  000100EC  A43100472D        mov     *(#word_8E5A), T0  ; XREF OUT: 0x00008E5A:word_8E5A
  000100F1  4804              ret
