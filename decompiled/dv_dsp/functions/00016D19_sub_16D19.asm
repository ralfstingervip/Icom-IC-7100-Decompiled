; ============================================================================
; Function: sub_16D19
; Address:  0x00016D19 - 0x00016D23 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0x0001405A (sub_13EEE) [Code_Near_Call]
; Callees (1):
;   -> 0x00028DF5 (sub_28DF5) [Code_Near_Call]
; ============================================================================

sub_16D19:
  ; XREF IN: 0x0001405A(Code_Near_Call)
  00016D19  4EFF              aadd    #-1, SP
  00016D1B  6C028DF5          call    sub_28DF5  ; XREF OUT: 0x00028DF5:sub_28DF5
  00016D1F  4E01              aadd    #1, SP
  00016D21  4804              ret
