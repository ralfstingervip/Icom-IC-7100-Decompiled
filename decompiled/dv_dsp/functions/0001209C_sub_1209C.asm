; ============================================================================
; Function: sub_1209C
; Address:  0x0001209C - 0x000120A8 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0x0001382D (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_1209C:
  ; XREF IN: 0x0001382D(Code_Near_Call)
  0001209C  C431004A0C        mov     T0, *(#word_9418)  ; XREF OUT: 0x00009418:word_9418
  000120A1  C531004A0D        mov     T1, *(#word_941A)  ; XREF OUT: 0x0000941A:word_941A
  000120A6  4804              ret
