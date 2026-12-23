; ============================================================================
; Function: sub_1411E
; Address:  0x0001411E - 0x0001413A (size=28 bytes, chunks=1)
; Callers (2):
;   <- 0x0001429D (sub_14201) [Code_Near_Call]
;   <- 0x00015998 (sub_157E1) [Code_Near_Call]
; ============================================================================

sub_1411E:
  ; XREF IN: 0x0001429D(Code_Near_Call), 0x00015998(Code_Near_Call)
  0001411E  F7310001002CFE    add     #1, *(#word_59FC)  ; XREF OUT: 0x000059FC:word_59FC
  00014125  3C5A              mov     #5, AR2
  00014127  A931002CFE        mov     *(#word_59FC), AR1  ; XREF OUT: 0x000059FC:word_59FC
  0001412C  1294A4            cmpu    AR1 < AR2, TC1
  0001412F  21                || nop
  00014130  9674              xcc     !TC1
  00014132  E63100002CFE      mov     #0, *(#word_59FC)  ; XREF OUT: 0x000059FC:word_59FC
  00014138  4804              ret
