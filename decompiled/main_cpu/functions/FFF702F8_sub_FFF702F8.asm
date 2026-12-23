; ============================================================================
; Function: sub_FFF702F8
; Address:  0xFFF702F8 - 0xFFF7030A (size=18 bytes, chunks=1)
; ============================================================================

sub_FFF702F8:
  FFF702F8  EF14              mov.l   r1, r4
  FFF702FA  09                bra.s   loc_FFF70303  ; XREF OUT: 0xFFF70303:loc_FFF70303
loc_FFF702FB:
  ; XREF IN: 0xFFF70307(Code_Near_Jump)
  FFF702FB  FD2925            mov.w   [r2+], r5
  FFF702FE  6013              sub     #1, r3
  FFF70300  FD2145            mov.w   r5, [r4+]
loc_FFF70303:
  ; XREF IN: 0xFFF702FA(Code_Near_Jump)
  FFF70303  5F33              movu.w  r3, r3
  FFF70305  6103              cmp     #0, r3
  FFF70307  2AF4              bgt.b   loc_FFF702FB  ; XREF OUT: 0xFFF702FB:loc_FFF702FB
  FFF70309  02                rts
