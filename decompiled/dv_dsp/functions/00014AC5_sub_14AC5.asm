; ============================================================================
; Function: sub_14AC5
; Address:  0x00014AC5 - 0x00014AD4 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0x000161A0 (sub_1619A) [Code_Near_Call]
; Callees (1):
;   -> 0x00014F1A (sub_14F1A) [Code_Near_Call]
; ============================================================================

sub_14AC5:
  ; XREF IN: 0x000161A0(Code_Near_Call)
  00014AC5  4EFF              aadd    #-1, SP
  00014AC7  6C014F1A          call    sub_14F1A  ; XREF OUT: 0x00014F1A:sub_14F1A
  00014ACB  C431001915        mov     T0, *(#word_322A)  ; XREF OUT: 0x0000322A:word_322A
  00014AD0  4E01              aadd    #1, SP
  00014AD2  4804              ret
