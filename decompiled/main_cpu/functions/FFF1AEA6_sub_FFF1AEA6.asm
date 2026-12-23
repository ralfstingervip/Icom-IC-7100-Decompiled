; ============================================================================
; Function: sub_FFF1AEA6
; Address:  0xFFF1AEA6 - 0xFFF1AEBA (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4AF64 (sub_FFF4AF54) [Code_Near_Call]
; ============================================================================

sub_FFF1AEA6:
  ; XREF IN: 0xFFF4AF64(Code_Near_Call)
  FFF1AEA6  EF14              mov.l   r1, r4
  FFF1AEA8  6601              mov.l   #0, r1
  FFF1AEAA  09                bra.s   loc_FFF1AEB3  ; XREF OUT: 0xFFF1AEB3:loc_FFF1AEB3
loc_FFF1AEAB:
  ; XREF IN: 0xFFF1AEB5(Code_Near_Jump)
  FFF1AEAB  FD3845            movu.b  [r4+], r5
  FFF1AEAE  6012              sub     #1, r2
  FFF1AEB0  FC3751            xor     r5, r1
loc_FFF1AEB3:
  ; XREF IN: 0xFFF1AEAA(Code_Near_Jump)
  FFF1AEB3  6102              cmp     #0, r2
  FFF1AEB5  2AF6              bgt.b   loc_FFF1AEAB  ; XREF OUT: 0xFFF1AEAB:loc_FFF1AEAB
  FFF1AEB7  5B11              movu.b  r1, r1
  FFF1AEB9  02                rts
