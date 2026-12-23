; ============================================================================
; Function: sub_159EB
; Address:  0x000159EB - 0x000159F2 (size=7 bytes, chunks=1)
; Callers (2):
;   <- 0x00014908 (sub_1486F) [Code_Near_Call]
;   <- 0x00014940 (sub_1486F) [Code_Near_Call]
; ============================================================================

sub_159EB:
  ; XREF IN: 0x00014908(Code_Near_Call), 0x00014940(Code_Near_Call)
  000159EB  A4310049EA        mov     *(#word_93D4), T0  ; XREF OUT: 0x000093D4:word_93D4
  000159F0  4804              ret
