; ============================================================================
; Function: sub_14EE6
; Address:  0x00014EE6 - 0x00014F1A (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0x000163B0 (sub_1638A) [Code_Near_Call]
; ============================================================================

sub_14EE6:
  ; XREF IN: 0x000163B0(Code_Near_Call)
  00014EE6  FB316000004972    mov     #6000h, *(#word_92E4)  ; XREF OUT: 0x000092E4:word_92E4
  00014EED  E63100004973      mov     #0, *(#word_92E6)  ; XREF OUT: 0x000092E6:word_92E6
  00014EF3  FB312AF8004974    mov     #2AF8h, *(#word_92E8)  ; XREF OUT: 0x000092E8:word_92E8
  00014EFA  E6310A004975      mov     #0Ah, *(#word_92EA)  ; XREF OUT: 0x000092EA:word_92EA
  00014F00  E63150004976      mov     #50h, *(#word_92EC)  ; XREF OUT: 0x000092EC:word_92EC
  00014F06  E63150004977      mov     #50h, *(#word_92EE)  ; XREF OUT: 0x000092EE:word_92EE
  00014F0C  E63100004978      mov     #0, *(#word_92F0)  ; XREF OUT: 0x000092F0:word_92F0
  00014F12  E63101004979      mov     #1, *(#word_92F2)  ; XREF OUT: 0x000092F2:word_92F2
  00014F18  4804              ret
