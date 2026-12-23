; ============================================================================
; Function: sub_FFF2B021
; Address:  0xFFF2B021 - 0xFFF2B044 (size=35 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2AED6 (sub_FFF2AE7B) [Code_Near_Jump]
;   <- 0xFFF2B255 (sub_FFF2B1FC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1B2FB (sub_FFF1B2FB) [Code_Near_Jump]
; ============================================================================

sub_FFF2B021:
  ; XREF IN: 0xFFF2AED6(Code_Near_Jump), 0xFFF2B255(Code_Near_Call)
  FFF2B021  EF14              mov.l   r1, r4
  FFF2B023  5B21              movu.b  r2, r1
  FFF2B025  755164            cmp     #64h, r1 ; 'd'
  FFF2B028  2904              blt.b   loc_FFF2B02C  ; XREF OUT: 0xFFF2B02C:loc_FFF2B02C
  FFF2B02A  6604              mov.l   #0, r4
loc_FFF2B02C:
  ; XREF IN: 0xFFF2B028(Code_Near_Jump)
  FFF2B02C  5B45              movu.b  r4, r5
  FFF2B02E  7112FF            add     #-1, r1, r2
  FFF2B031  751537            mul     #37h, r5 ; '7'
  FFF2B034  FB120EBA0000      mov.l   #byte_BA0E, r1  ; XREF OUT: 0x0000BA0E:byte_BA0E
  FFF2B03A  4B51              add     r5, r1
  FFF2B03C  5B33              movu.b  r3, r3
  FFF2B03E  5B22              movu.b  r2, r2
  FFF2B040  04BB02FF          bra.a   sub_FFF1B2FB  ; XREF OUT: 0xFFF1B2FB:sub_FFF1B2FB
