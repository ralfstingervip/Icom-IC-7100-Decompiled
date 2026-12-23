; ============================================================================
; Function: sub_FFF6593C
; Address:  0xFFF6593C - 0xFFF65953 (size=23 bytes, chunks=1)
; Callers (16):
;   <- 0xFFF0E3E5 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF676DB (sub_FFF6760A) [Code_Near_Call]
;   <- 0xFFF68998 (sub_FFF68976) [Code_Near_Call]
;   <- 0xFFF6A221 (sub_FFF6A105) [Code_Near_Jump]
;   <- 0xFFF6DAE4 (sub_FFF6DA93) [Code_Near_Call]
;   <- 0xFFF6DB02 (sub_FFF6DA93) [Code_Near_Call]
;   <- 0xFFF6DB17 (sub_FFF6DA93) [Code_Near_Call]
;   <- 0xFFF6DB26 (sub_FFF6DA93) [Code_Near_Call]
;   <- 0xFFF6EF71 (sub_FFF6EF1D) [Code_Near_Call]
;   <- 0xFFF6EF92 (sub_FFF6EF1D) [Code_Near_Call]
;   <- 0xFFF6EFA7 (sub_FFF6EF1D) [Code_Near_Call]
;   <- 0xFFF6EFB6 (sub_FFF6EF1D) [Code_Near_Call]
;   <- 0xFFF70054 (sub_FFF70000) [Code_Near_Call]
;   <- 0xFFF70070 (sub_FFF70000) [Code_Near_Call]
;   <- 0xFFF70091 (sub_FFF70000) [Code_Near_Call]
;   <- 0xFFF700A1 (sub_FFF70000) [Code_Near_Call]
; ============================================================================

sub_FFF6593C:
  ; XREF IN: 0xFFF0E3E5(Code_Near_Call), 0xFFF676DB(Code_Near_Call), 0xFFF68998(Code_Near_Call), 0xFFF6A221(Code_Near_Jump), 0xFFF6DAE4(Code_Near_Call), 0xFFF6DB02(Code_Near_Call), 0xFFF6DB17(Code_Near_Call), 0xFFF6DB26(Code_Near_Call), ... (+8)
  FFF6593C  5B11              movu.b  r1, r1
  FFF6593E  755110            cmp     #10h, r1
  FFF65941  2811              bge.b   loc_FFF65952  ; XREF OUT: 0xFFF65952:loc_FFF65952
  FFF65943  FB52E478F8FF      mov.l   #unk_FFF878E4, r5  ; XREF OUT: 0xFFF878E4:unk_FFF878E4
  FFF65949  6C31              shll    #3, r1
  FFF6594B  4B15              add     r1, r5
  FFF6594D  EC54              mov.l   [r5], r4
  FFF6594F  F84401            mov.b   #1, [r4]
loc_FFF65952:
  ; XREF IN: 0xFFF65941(Code_Near_Jump)
  FFF65952  02                rts
