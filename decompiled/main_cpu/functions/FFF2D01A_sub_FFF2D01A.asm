; ============================================================================
; Function: sub_FFF2D01A
; Address:  0xFFF2D01A - 0xFFF2D037 (size=29 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF080BD (sub_FFF08046) [Code_Near_Call]
;   <- 0xFFF08E8C (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF09102 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF2D03F (sub_FFF2D037) [Code_Near_Jump]
;   <- 0xFFF2E4EB (sub_FFF2E41D) [Code_Near_Call]
;   <- 0xFFF2E574 (sub_FFF38DB3) [Code_Near_Call]
; ============================================================================

sub_FFF2D01A:
  ; XREF IN: 0xFFF080BD(Code_Near_Call), 0xFFF08E8C(Code_Near_Call), 0xFFF09102(Code_Near_Call), 0xFFF2D03F(Code_Near_Jump), 0xFFF2E4EB(Code_Near_Call), 0xFFF2E574(Code_Near_Call)
  FFF2D01A  5B14              movu.b  r1, r4
  FFF2D01C  FB52785BF8FF      mov.l   #unk_FFF85B78, r5  ; XREF OUT: 0xFFF85B78:unk_FFF85B78
  FFF2D022  751424            mul     #24h, r4 ; '$'
  FFF2D025  4B45              add     r4, r5
  FFF2D027  EC54              mov.l   [r5], r4
  FFF2D029  6104              cmp     #0, r4
  FFF2D02B  13                beq.s   loc_FFF2D02E  ; XREF OUT: 0xFFF2D02E:loc_FFF2D02E
  FFF2D02C  7F14              jsr     r4
loc_FFF2D02E:
  ; XREF IN: 0xFFF2D02B(Code_Near_Jump)
  FFF2D02E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2D034  F054              bset    #4, [r5].b
  FFF2D036  02                rts
