; ============================================================================
; Function: sub_16D23
; Address:  0x00016D23 - 0x00016D2D (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0x00013D87 (sub_13D0B) [Code_Near_Call]
; Callees (1):
;   -> 0x000250C6 (sub_250C6) [Code_Near_Call]
; ============================================================================

sub_16D23:
  ; XREF IN: 0x00013D87(Code_Near_Call)
  00016D23  4EFF              aadd    #-1, SP
  00016D25  6C0250C6          call    sub_250C6  ; XREF OUT: 0x000250C6:sub_250C6
  00016D29  4E01              aadd    #1, SP
  00016D2B  4804              ret
