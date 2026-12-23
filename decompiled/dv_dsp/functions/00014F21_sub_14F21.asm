; ============================================================================
; Function: sub_14F21
; Address:  0x00014F21 - 0x00014F28 (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0x00014BB0 (sub_14B17) [Code_Near_Call]
; ============================================================================

sub_14F21:
  ; XREF IN: 0x00014BB0(Code_Near_Call)
  00014F21  A4310047ED        mov     *(#word_8FDA), T0  ; XREF OUT: 0x00008FDA:word_8FDA
  00014F26  4804              ret
