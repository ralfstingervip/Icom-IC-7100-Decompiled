; ============================================================================
; Function: sub_FFF57AB7
; Address:  0xFFF57AB7 - 0xFFF57ACD (size=22 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3388C (sub_FFF33682) [Code_Near_Call]
;   <- 0xFFF4BA86 (sub_FFF4B9FF) [Code_Near_Call]
;   <- 0xFFF4C511 (sub_FFF4C433) [Code_Near_Call]
;   <- 0xFFF53388 (sub_FFF53336) [Code_Near_Call]
; ============================================================================

sub_FFF57AB7:
  ; XREF IN: 0xFFF3388C(Code_Near_Call), 0xFFF4BA86(Code_Near_Call), 0xFFF4C511(Code_Near_Call), 0xFFF53388(Code_Near_Call)
  FFF57AB7  6E67              pushm   r6-r7
  FFF57AB9  EF27              mov.l   r2, r7
  FFF57ABB  6212              add     #1, r2
  FFF57ABD  6663              mov.l   #6, r3
  FFF57ABF  EF16              mov.l   r1, r6
  FFF57AC1  7F8F              smovf
  FFF57AC3  3C6620            mov.b   #20h, 6[r6] ; ' '
  FFF57AC6  C5760707          mov.b   7[r7], 7[r6]
  FFF57ACA  3F6702            rtsd    #8, r6-r7
