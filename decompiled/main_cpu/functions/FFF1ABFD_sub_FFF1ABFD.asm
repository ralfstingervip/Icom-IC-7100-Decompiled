; ============================================================================
; Function: sub_FFF1ABFD
; Address:  0xFFF1ABFD - 0xFFF1AC14 (size=23 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF22B3F (sub_FFF22B0B) [Code_Near_Call]
;   <- 0xFFF22B48 (sub_FFF22B0B) [Code_Near_Call]
; ============================================================================

sub_FFF1ABFD:
  ; XREF IN: 0xFFF22B3F(Code_Near_Call), 0xFFF22B48(Code_Near_Call)
  FFF1ABFD  4B31              add     r3, r1
  FFF1ABFF  6011              sub     #1, r1
  FFF1AC01  2E0C              bra.b   loc_FFF1AC0D  ; XREF OUT: 0xFFF1AC0D:loc_FFF1AC0D
loc_FFF1AC03:
  ; XREF IN: 0xFFF1AC0F(Code_Near_Jump)
  FFF1AC03  5815              movu.b  [r1], r5
  FFF1AC05  C312              mov.b   r2, [r1]
  FFF1AC07  EF52              mov.l   r5, r2
  FFF1AC09  6011              sub     #1, r1
  FFF1AC0B  6013              sub     #1, r3
loc_FFF1AC0D:
  ; XREF IN: 0xFFF1AC01(Code_Near_Jump)
  FFF1AC0D  6103              cmp     #0, r3
  FFF1AC0F  21F4              bne.b   loc_FFF1AC03  ; XREF OUT: 0xFFF1AC03:loc_FFF1AC03
  FFF1AC11  5B21              movu.b  r2, r1
  FFF1AC13  02                rts
