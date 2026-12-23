; ============================================================================
; Function: sub_1618D
; Address:  0x0001618D - 0x0001619A (size=13 bytes, chunks=1)
; Callers (4):
;   <- 0x000161F5 (sub_1619A) [Code_Near_Call]
;   <- 0x0001639A (sub_1638A) [Code_Near_Call]
;   <- 0x000163A1 (sub_1638A) [Code_Near_Call]
;   <- 0x00016948 (sub_16932) [Code_Near_Call]
; ============================================================================

sub_1618D:
  ; XREF IN: 0x000161F5(Code_Near_Call), 0x0001639A(Code_Near_Call), 0x000163A1(Code_Near_Call), 0x00016948(Code_Near_Call)
  0001618D  C431004A30        mov     T0, *(#word_9460)  ; XREF OUT: 0x00009460:word_9460
  00016192  E63100004A31      mov     #0, *(#word_9462)  ; XREF OUT: 0x00009462:word_9462
  00016198  4804              ret
