; ============================================================================
; Function: sub_16D94
; Address:  0x00016D94 - 0x00016D9E (size=10 bytes, chunks=1)
; Callers (4):
;   <- 0x00014352 (sub_1432E) [Code_Near_Call]
;   <- 0x00014452 (sub_14425) [Code_Near_Call]
;   <- 0x000144A2 (sub_14466) [Code_Near_Call]
;   <- 0x000144D9 (sub_144B0) [Code_Near_Call]
; Callees (1):
;   -> 0x00026A16 (sub_26A16) [Code_Near_Call]
; ============================================================================

sub_16D94:
  ; XREF IN: 0x00014352(Code_Near_Call), 0x00014452(Code_Near_Call), 0x000144A2(Code_Near_Call), 0x000144D9(Code_Near_Call)
  00016D94  4EFF              aadd    #-1, SP
  00016D96  6C026A16          call    sub_26A16  ; XREF OUT: 0x00026A16:sub_26A16
  00016D9A  4E01              aadd    #1, SP
  00016D9C  4804              ret
