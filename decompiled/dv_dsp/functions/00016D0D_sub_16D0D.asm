; ============================================================================
; Function: sub_16D0D
; Address:  0x00016D0D - 0x00016D17 (size=10 bytes, chunks=1)
; Callers (3):
;   <- 0x00014445 (sub_14425) [Code_Near_Call]
;   <- 0x00014495 (sub_14466) [Code_Near_Call]
;   <- 0x000144CC (sub_144B0) [Code_Near_Call]
; Callees (1):
;   -> 0x00028CF4 (sub_28CF4) [Code_Near_Call]
; ============================================================================

sub_16D0D:
  ; XREF IN: 0x00014445(Code_Near_Call), 0x00014495(Code_Near_Call), 0x000144CC(Code_Near_Call)
  00016D0D  4EFF              aadd    #-1, SP
  00016D0F  6C028CF4          call    sub_28CF4  ; XREF OUT: 0x00028CF4:sub_28CF4
  00016D13  4E01              aadd    #1, SP
  00016D15  4804              ret
