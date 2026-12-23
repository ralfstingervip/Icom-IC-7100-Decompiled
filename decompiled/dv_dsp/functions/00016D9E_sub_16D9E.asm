; ============================================================================
; Function: sub_16D9E
; Address:  0x00016D9E - 0x00016DA8 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0x00013FBE (sub_13EEE) [Code_Near_Call]
; Callees (1):
;   -> 0x00026664 (sub_26664) [Code_Near_Call]
; ============================================================================

sub_16D9E:
  ; XREF IN: 0x00013FBE(Code_Near_Call)
  00016D9E  4EFF              aadd    #-1, SP
  00016DA0  6C026664          call    sub_26664  ; XREF OUT: 0x00026664:sub_26664
  00016DA4  4E01              aadd    #1, SP
  00016DA6  4804              ret
