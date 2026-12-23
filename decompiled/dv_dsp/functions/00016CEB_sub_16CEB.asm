; ============================================================================
; Function: sub_16CEB
; Address:  0x00016CEB - 0x00016CF5 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0x00028C83 (sub_28C83) [Code_Near_Call]
; ============================================================================

sub_16CEB:
  00016CEB  4EFF              aadd    #-1, SP
  00016CED  6C028C83          call    sub_28C83  ; XREF OUT: 0x00028C83:sub_28C83
  00016CF1  4E01              aadd    #1, SP
  00016CF3  4804              ret
