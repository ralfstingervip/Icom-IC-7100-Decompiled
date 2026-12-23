; ============================================================================
; Function: sub_13967
; Address:  0x00013967 - 0x00013970 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0x00015A2E (sub_15A00) [Code_Near_Call]
;   <- 0x00015A64 (sub_15A36) [Code_Near_Call]
; ============================================================================

sub_13967:
  ; XREF IN: 0x00015A2E(Code_Near_Call), 0x00015A64(Code_Near_Call)
  00013967  F5310002004571    or      #2, *(#word_8AE2)  ; XREF OUT: 0x00008AE2:word_8AE2
  0001396E  4804              ret
