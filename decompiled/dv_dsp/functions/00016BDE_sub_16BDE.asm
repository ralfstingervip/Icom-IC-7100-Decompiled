; ============================================================================
; Function: sub_16BDE
; Address:  0x00016BDE - 0x00016BE5 (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0x00013581 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_16BDE:
  ; XREF IN: 0x00013581(Code_Near_Call)
  00016BDE  A431004A3E        mov     *(#word_947C), T0  ; XREF OUT: 0x0000947C:word_947C
  00016BE3  4804              ret
