; ============================================================================
; Function: sub_FFF1AE8B
; Address:  0xFFF1AE8B - 0xFFF1AE9E (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1AE9E (sub_FFF1AE9E) [Code_Near_Call]
; ============================================================================

sub_FFF1AE8B:
  ; XREF IN: 0xFFF1AE9E(Code_Near_Call)
  FFF1AE8B  EF14              mov.l   r1, r4
  FFF1AE8D  6601              mov.l   #0, r1
  FFF1AE8F  08                bra.s   loc_FFF1AE97  ; XREF OUT: 0xFFF1AE97:loc_FFF1AE97
loc_FFF1AE90:
  ; XREF IN: 0xFFF1AE99(Code_Near_Jump)
  FFF1AE90  FD3845            movu.b  [r4+], r5
  FFF1AE93  6012              sub     #1, r2
  FFF1AE95  4B51              add     r5, r1
loc_FFF1AE97:
  ; XREF IN: 0xFFF1AE8F(Code_Near_Jump)
  FFF1AE97  6102              cmp     #0, r2
  FFF1AE99  2AF7              bgt.b   loc_FFF1AE90  ; XREF OUT: 0xFFF1AE90:loc_FFF1AE90
  FFF1AE9B  5B11              movu.b  r1, r1
  FFF1AE9D  02                rts
