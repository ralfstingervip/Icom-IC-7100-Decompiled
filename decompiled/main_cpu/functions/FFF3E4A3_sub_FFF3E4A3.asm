; ============================================================================
; Function: sub_FFF3E4A3
; Address:  0xFFF3E4A3 - 0xFFF3E4C5 (size=34 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3E3EF (sub_FFF3E37B) [Code_Near_Call]
;   <- 0xFFF3E401 (sub_FFF3E37B) [Code_Near_Call]
;   <- 0xFFF3E57E (sub_FFF3E55A) [Code_Near_Call]
;   <- 0xFFF3E658 (sub_FFF3E55A) [Code_Near_Call]
; ============================================================================

sub_FFF3E4A3:
  ; XREF IN: 0xFFF3E3EF(Code_Near_Call), 0xFFF3E401(Code_Near_Call), 0xFFF3E57E(Code_Near_Call), 0xFFF3E658(Code_Near_Call)
  FFF3E4A3  FB32F8090000      mov.l   #byte_9F8, r3  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E4A9  AA35              mov.l   20h[r3], r5
  FFF3E4AB  EF1F              mov.l   r1, r15
  FFF3E4AD  EC54              mov.l   [r5], r4
  FFF3E4AF  6601              mov.l   #0, r1
  FFF3E4B1  6104              cmp     #0, r4
  FFF3E4B3  2511              bleu.b  loc_FFF3E4C4  ; XREF OUT: 0xFFF3E4C4:loc_FFF3E4C4
  FFF3E4B5  5835              movu.b  [r3], r5
  FFF3E4B7  A83A              mov.l   4[r3], r2
  FFF3E4B9  6A15              shar    #1, r5
  FFF3E4BB  5BF3              movu.b  r15, r3
  FFF3E4BD  4353              sub     r5, r3
  FFF3E4BF  4F32              mul     r3, r2
  FFF3E4C1  FF2142            add     r4, r2, r1
loc_FFF3E4C4:
  ; XREF IN: 0xFFF3E4B3(Code_Near_Jump)
  FFF3E4C4  02                rts
