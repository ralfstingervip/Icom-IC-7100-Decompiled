; ============================================================================
; Function: sub_14B09
; Address:  0x00014B09 - 0x00014B17 (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0x00012267 (sub_12256) [Code_Near_Call]
;   <- 0x000122B0 (sub_1228B) [Code_Near_Call]
; ============================================================================

sub_14B09:
  ; XREF IN: 0x00012267(Code_Near_Call), 0x000122B0(Code_Near_Call)
  00014B09  E6310000190C      mov     #0, *(#word_3218)  ; XREF OUT: 0x00003218:word_3218
  00014B0F  E6310000190D      mov     #0, *(#word_321A)  ; XREF OUT: 0x0000321A:word_321A
  00014B15  4804              ret
