; ============================================================================
; Function: sub_16CF5
; Address:  0x00016CF5 - 0x00016CFF (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0x00013FF0 (sub_13EEE) [Code_Near_Call]
; Callees (1):
;   -> 0x00028CBA (sub_28CBA) [Code_Near_Call]
; ============================================================================

sub_16CF5:
  ; XREF IN: 0x00013FF0(Code_Near_Call)
  00016CF5  4EFF              aadd    #-1, SP
  00016CF7  6C028CBA          call    sub_28CBA  ; XREF OUT: 0x00028CBA:sub_28CBA
  00016CFB  4E01              aadd    #1, SP
  00016CFD  4804              ret
