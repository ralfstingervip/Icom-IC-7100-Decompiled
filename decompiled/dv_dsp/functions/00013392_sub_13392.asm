; ============================================================================
; Function: sub_13392
; Address:  0x00013392 - 0x0001339B (size=9 bytes, chunks=1)
; Callers (5):
;   <- 0x00011453 (sub_10CDC) [Code_Near_Call]
;   <- 0x0001149A (sub_10CDC) [Code_Near_Call]
;   <- 0x000135B4 (sub_133B3) [Code_Near_Call]
;   <- 0x000135DB (sub_133B3) [Code_Near_Call]
;   <- 0x00013626 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_13392:
  ; XREF IN: 0x00011453(Code_Near_Call), 0x0001149A(Code_Near_Call), 0x000135B4(Code_Near_Call), 0x000135DB(Code_Near_Call), 0x00013626(Code_Near_Call)
  00013392  F431FFFB004571    and     #0FFFBh, *(#word_8AE2)  ; XREF OUT: 0x00008AE2:word_8AE2
  00013399  4804              ret
