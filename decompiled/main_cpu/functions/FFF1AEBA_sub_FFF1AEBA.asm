; ============================================================================
; Function: sub_FFF1AEBA
; Address:  0xFFF1AEBA - 0xFFF1AF11 (size=87 bytes, chunks=1)
; Callers (23):
;   <- 0xFFF0C4AB (sub_FFF0C488) [Code_Near_Call]
;   <- 0xFFF0C647 (sub_FFF0C816) [Code_Near_Call]
;   <- 0xFFF0C780 (sub_FFF0C816) [Code_Near_Call]
;   <- 0xFFF0DDC4 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DE3A (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E2BD (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF2CEBD (sub_FFF2CE54) [Code_Near_Call]
;   <- 0xFFF2CECC (sub_FFF2CE54) [Code_Near_Call]
;   <- 0xFFF30A3F (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30A4A (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF499B9 (sub_FFF499A6) [Code_Near_Call]
;   <- 0xFFF5DE3D (sub_FFF5DD10) [Code_Near_Call]
;   <- 0xFFF5E3E7 (sub_FFF5E2CC) [Code_Near_Call]
;   <- 0xFFF5E438 (sub_FFF5E429) [Code_Near_Call]
;   <- 0xFFF5F117 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF602CF (sub_FFF60259) [Code_Near_Call]
;   <- 0xFFF603AE (sub_FFF6032E) [Code_Near_Call]
;   <- 0xFFF603C2 (sub_FFF6032E) [Code_Near_Call]
;   <- 0xFFF606A2 (sub_FFF60606) [Code_Near_Call]
;   <- 0xFFF62E4E (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF63217 (sub_FFF631D0) [Code_Near_Call]
;   <- 0xFFF639E3 (sub_FFF639A5) [Code_Near_Call]
;   <- 0xFFF7434E (sub_FFF7420A) [Code_Near_Call]
; ============================================================================

sub_FFF1AEBA:
  ; XREF IN: 0xFFF0C4AB(Code_Near_Call), 0xFFF0C647(Code_Near_Call), 0xFFF0C780(Code_Near_Call), 0xFFF0DDC4(Code_Near_Call), 0xFFF0DE3A(Code_Near_Call), 0xFFF0E2BD(Code_Near_Call), 0xFFF2CEBD(Code_Near_Call), 0xFFF2CECC(Code_Near_Call), ... (+15)
  FFF1AEBA  7EA6              push.l  r6
  FFF1AEBC  660F              mov.l   #0, r15
  FFF1AEBE  EF36              mov.l   r3, r6
  FFF1AEC0  EFF3              mov.l   r15, r3
loc_FFF1AEC2:
  ; XREF IN: 0xFFF1AF07(Code_Near_Jump)
  FFF1AEC2  5B33              movu.b  r3, r3
  FFF1AEC4  4763              cmp     r6, r3
  FFF1AEC6  2046              beq.b   loc_FFF1AF0C  ; XREF OUT: 0xFFF1AF0C:loc_FFF1AF0C
  FFF1AEC8  FD3824            movu.b  [r2+], r4
  FFF1AECB  755430            cmp     #30h, r4 ; '0'
  FFF1AECE  291B              blt.b   loc_FFF1AEE9  ; XREF OUT: 0xFFF1AEE9:loc_FFF1AEE9
  FFF1AED0  755439            cmp     #39h, r4 ; '9'
  FFF1AED3  2B11              ble.b   loc_FFF1AEE4  ; XREF OUT: 0xFFF1AEE4:loc_FFF1AEE4
  FFF1AED5  755441            cmp     #41h, r4 ; 'A'
  FFF1AED8  2911              blt.b   loc_FFF1AEE9  ; XREF OUT: 0xFFF1AEE9:loc_FFF1AEE9
  FFF1AEDA  755446            cmp     #46h, r4 ; 'F'
  FFF1AEDD  2A0C              bgt.b   loc_FFF1AEE9  ; XREF OUT: 0xFFF1AEE9:loc_FFF1AEE9
  FFF1AEDF  7144C9            add     #-37h, r4, r4
  FFF1AEE2  2E14              bra.b   loc_FFF1AEF6  ; XREF OUT: 0xFFF1AEF6:loc_FFF1AEF6
loc_FFF1AEE4:
  ; XREF IN: 0xFFF1AED3(Code_Near_Jump)
  FFF1AEE4  7144D0            add     #-30h, r4, r4
  FFF1AEE7  2E0F              bra.b   loc_FFF1AEF6  ; XREF OUT: 0xFFF1AEF6:loc_FFF1AEF6
loc_FFF1AEE9:
  ; XREF IN: 0xFFF1AECE(Code_Near_Jump), 0xFFF1AED8(Code_Near_Jump), 0xFFF1AEDD(Code_Near_Jump)
  FFF1AEE9  755461            cmp     #61h, r4 ; 'a'
  FFF1AEEC  291D              blt.b   loc_FFF1AF09  ; XREF OUT: 0xFFF1AF09:loc_FFF1AF09
  FFF1AEEE  755466            cmp     #66h, r4 ; 'f'
  FFF1AEF1  2A18              bgt.b   loc_FFF1AF09  ; XREF OUT: 0xFFF1AF09:loc_FFF1AF09
  FFF1AEF3  7144A9            add     #-57h, r4, r4
loc_FFF1AEF6:
  ; XREF IN: 0xFFF1AEE2(Code_Near_Jump), 0xFFF1AEE7(Code_Near_Jump)
  FFF1AEF6  7C03              btst    #0, r3
  FFF1AEF8  11                beq.s   loc_FFF1AF01  ; XREF OUT: 0xFFF1AF01:loc_FFF1AF01
  FFF1AEF9  5815              movu.b  [r1], r5
  FFF1AEFB  5745              or      r4, r5
  FFF1AEFD  FD2015            mov.b   r5, [r1+]
  FFF1AF00  0D                bra.s   loc_FFF1AF05  ; XREF OUT: 0xFFF1AF05:loc_FFF1AF05
loc_FFF1AF01:
  ; XREF IN: 0xFFF1AEF8(Code_Near_Jump)
  FFF1AF01  6C44              shll    #4, r4
  FFF1AF03  C314              mov.b   r4, [r1]
loc_FFF1AF05:
  ; XREF IN: 0xFFF1AF00(Code_Near_Jump)
  FFF1AF05  6213              add     #1, r3
  FFF1AF07  2EBB              bra.b   loc_FFF1AEC2  ; XREF OUT: 0xFFF1AEC2:loc_FFF1AEC2
loc_FFF1AF09:
  ; XREF IN: 0xFFF1AEEC(Code_Near_Jump), 0xFFF1AEF1(Code_Near_Jump)
  FFF1AF09  FBF6FF            mov.l   #-1, r15
loc_FFF1AF0C:
  ; XREF IN: 0xFFF1AEC6(Code_Near_Jump)
  FFF1AF0C  EFF1              mov.l   r15, r1
  FFF1AF0E  3F6601            rtsd    #4, r6-r6
