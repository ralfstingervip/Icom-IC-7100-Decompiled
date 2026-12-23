; ============================================================================
; Function: sub_FFF6FFF6
; Address:  0xFFF6FFF6 - 0xFFF70000 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6FFD0 (sub_FFF6FF7F) [Code_Near_Jump]
;   <- 0xFFF6FFDD (sub_FFF6FF7F) [Code_Near_Jump]
; ============================================================================

sub_FFF6FFF6:
  ; XREF IN: 0xFFF8CD18(Data_Offset)
  FFF6FFF6  429D2B01          sub     12Bh[r9], r13
  FFF6FFFA  00                brk
  FFF6FFFB  C345              mov.b   r5, [r4]
loc_FFF6FFFD:
  ; XREF IN: 0xFFF6FFD0(Code_Near_Jump), 0xFFF6FFDD(Code_Near_Jump)
  FFF6FFFD  3F6601            rtsd    #4, r6-r6
