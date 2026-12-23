; ============================================================================
; Function: sub_FFF330C1
; Address:  0xFFF330C1 - 0xFFF3314A (size=137 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF339D8 (sub_FFF33682) [Code_Near_Call]
; ============================================================================

sub_FFF330C1:
  ; XREF IN: 0xFFF339D8(Code_Near_Call)
  FFF330C1  7EA6              push.l  r6
  FFF330C3  EF2F              mov.l   r2, r15
  FFF330C5  FD7892E803        divu    #3E8h, r2
  FFF330CA  EF24              mov.l   r2, r4
  FFF330CC  6603              mov.l   #0, r3
  FFF330CE  EF32              mov.l   r3, r2
  FFF330D0  6104              cmp     #0, r4
  FFF330D2  200C              beq.b   loc_FFF330DE  ; XREF OUT: 0xFFF330DE:loc_FFF330DE
  FFF330D4  6612              mov.l   #1, r2
  FFF330D6  714530            add     #30h, r4, r5 ; '0'
  FFF330D9  FD2015            mov.b   r5, [r1+]
  FFF330DC  EF23              mov.l   r2, r3
loc_FFF330DE:
  ; XREF IN: 0xFFF330D2(Code_Near_Jump)
  FFF330DE  EFF5              mov.l   r15, r5
  FFF330E0  FD7895E803        divu    #3E8h, r5
  FFF330E5  7615E803          mul     #3E8h, r5
  FFF330E9  FF065F            sub     r5, r15, r6
  FFF330EC  EF64              mov.l   r6, r4
  FFF330EE  FD749464          divu    #64h, r4 ; 'd'
  FFF330F2  713F01            add     #1, r3, r15
  FFF330F5  6104              cmp     #0, r4
  FFF330F7  1D                bne.s   loc_FFF330FC  ; XREF OUT: 0xFFF330FC:loc_FFF330FC
  FFF330F8  6112              cmp     #1, r2
  FFF330FA  2114              bne.b   loc_FFF3310E  ; XREF OUT: 0xFFF3310E:loc_FFF3310E
loc_FFF330FC:
  ; XREF IN: 0xFFF330F7(Code_Near_Jump)
  FFF330FC  6104              cmp     #0, r4
  FFF330FE  1D                bne.s   loc_FFF33103  ; XREF OUT: 0xFFF33103:loc_FFF33103
  FFF330FF  F8140F            mov.b   #0Fh, [r1]
  FFF33102  0E                bra.s   loc_FFF33108  ; XREF OUT: 0xFFF33108:loc_FFF33108
loc_FFF33103:
  ; XREF IN: 0xFFF330FE(Code_Near_Jump)
  FFF33103  714530            add     #30h, r4, r5 ; '0'
  FFF33106  C315              mov.b   r5, [r1]
loc_FFF33108:
  ; XREF IN: 0xFFF33102(Code_Near_Jump)
  FFF33108  6211              add     #1, r1
  FFF3310A  6612              mov.l   #1, r2
  FFF3310C  621F              add     #1, r15
loc_FFF3310E:
  ; XREF IN: 0xFFF330FA(Code_Near_Jump)
  FFF3310E  EF65              mov.l   r6, r5
  FFF33110  FD749564          divu    #64h, r5 ; 'd'
  FFF33114  751564            mul     #64h, r5 ; 'd'
  FFF33117  4356              sub     r5, r6
  FFF33119  EF64              mov.l   r6, r4
  FFF3311B  FD74940A          divu    #0Ah, r4
  FFF3311F  6104              cmp     #0, r4
  FFF33121  1D                bne.s   loc_FFF33126  ; XREF OUT: 0xFFF33126:loc_FFF33126
  FFF33122  6112              cmp     #1, r2
  FFF33124  2112              bne.b   loc_FFF33136  ; XREF OUT: 0xFFF33136:loc_FFF33136
loc_FFF33126:
  ; XREF IN: 0xFFF33121(Code_Near_Jump)
  FFF33126  6104              cmp     #0, r4
  FFF33128  1D                bne.s   loc_FFF3312D  ; XREF OUT: 0xFFF3312D:loc_FFF3312D
  FFF33129  F8140F            mov.b   #0Fh, [r1]
  FFF3312C  0E                bra.s   loc_FFF33132  ; XREF OUT: 0xFFF33132:loc_FFF33132
loc_FFF3312D:
  ; XREF IN: 0xFFF33128(Code_Near_Jump)
  FFF3312D  714530            add     #30h, r4, r5 ; '0'
  FFF33130  C315              mov.b   r5, [r1]
loc_FFF33132:
  ; XREF IN: 0xFFF3312C(Code_Near_Jump)
  FFF33132  6211              add     #1, r1
  FFF33134  621F              add     #1, r15
loc_FFF33136:
  ; XREF IN: 0xFFF33124(Code_Near_Jump)
  FFF33136  EF65              mov.l   r6, r5
  FFF33138  FD74950A          divu    #0Ah, r5
  FFF3313C  63A5              mul     #0Ah, r5
  FFF3313E  4356              sub     r5, r6
  FFF33140  716430            add     #30h, r6, r4 ; '0'
  FFF33143  C314              mov.b   r4, [r1]
  FFF33145  5BF1              movu.b  r15, r1
  FFF33147  3F6601            rtsd    #4, r6-r6
