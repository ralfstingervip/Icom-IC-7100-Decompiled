; ============================================================================
; Function: sub_115E8
; Address:  0x000115E8 - 0x000115F0 (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0x00015BC5 (sub_15A70) [Code_Near_Call]
;   <- 0x00015C4B (sub_15A70) [Code_Near_Call]
; ============================================================================

sub_115E8:
  ; XREF IN: 0x00015BC5(Code_Near_Call), 0x00015C4B(Code_Near_Call)
  000115E8  E63100004727      mov     #0, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
  000115EE  4804              ret
