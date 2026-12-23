; ============================================================================
; Function: sub_16D03
; Address:  0x00016D03 - 0x00016D0D (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0x00014345 (sub_1432E) [Code_Near_Call]
; Callees (1):
;   -> 0x00024D78 (sub_24D78) [Code_Near_Call]
; ============================================================================

sub_16D03:
  ; XREF IN: 0x00014345(Code_Near_Call)
  00016D03  4EFF              aadd    #-1, SP
  00016D05  6C024D78          call    sub_24D78  ; XREF OUT: 0x00024D78:sub_24D78
  00016D09  4E01              aadd    #1, SP
  00016D0B  4804              ret
