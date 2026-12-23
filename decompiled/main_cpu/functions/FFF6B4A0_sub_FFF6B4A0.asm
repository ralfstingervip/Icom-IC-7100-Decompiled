; ============================================================================
; Function: sub_FFF6B4A0
; Address:  0xFFF6B4A0 - 0xFFF6B4D7 (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF32E30 (sub_FFF32E1E) [Code_Near_Call]
; ============================================================================

sub_FFF6B4A0:
  ; XREF IN: 0xFFF32E30(Code_Near_Call)
  FFF6B4A0  6E67              pushm   r6-r7
  FFF6B4A2  EF16              mov.l   r1, r6
  FFF6B4A4  EF27              mov.l   r2, r7
  FFF6B4A6  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6B4AC  6602              mov.l   #0, r2
  FFF6B4AE  FB36FF            mov.l   #-1, r3
  FFF6B4B1  7F80              suntil.b
  FFF6B4B3  FB46FE            mov.l   #-2, r4
  FFF6B4B6  4334              sub     r3, r4
  FFF6B4B8  5B77              movu.b  r7, r7
  FFF6B4BA  5B45              movu.b  r4, r5
  FFF6B4BC  FC1757            min     r5, r7
  FFF6B4BF  EF61              mov.l   r6, r1
  FFF6B4C1  FB22A1220000      mov.l   #byte_22A1, r2  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6B4C7  5B73              movu.b  r7, r3
  FFF6B4C9  4B36              add     r3, r6
  FFF6B4CB  7F87              smovu
  FFF6B4CD  6602              mov.l   #0, r2
  FFF6B4CF  FF0136            sub     r3, r6, r1
  FFF6B4D2  7F88              sstr.b
  FFF6B4D4  3F6702            rtsd    #8, r6-r7
