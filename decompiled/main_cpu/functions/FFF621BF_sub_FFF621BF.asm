; ============================================================================
; Function: sub_FFF621BF
; Address:  0xFFF621BF - 0xFFF6220F (size=80 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF62216 (sub_FFF6220F) [Code_Near_Jump]
;   <- 0xFFF622D7 (sub_FFF62277) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
; ============================================================================

sub_FFF621BF:
  ; XREF IN: 0xFFF62216(Code_Near_Jump), 0xFFF622D7(Code_Near_Call)
  FFF621BF  7EA6              push.l  r6
  FFF621C1  6040              sub     #4, sp
  FFF621C3  5B22              movu.b  r2, r2
  FFF621C5  EF16              mov.l   r1, r6
  FFF621C7  5B33              movu.b  r3, r3
  FFF621C9  6102              cmp     #0, r2
  FFF621CB  2114              bne.b   loc_FFF621DF  ; XREF OUT: 0xFFF621DF:loc_FFF621DF
  FFF621CD  FB52A478F8FF      mov.l   #byte_FFF878A4, r5; BE32 data -> 0xFFF9F136  ; XREF OUT: 0xFFF878A4:byte_FFF878A4
  FFF621D3  FE6352            mov.l   [r3, r5], r2
  FFF621D6  6653              mov.l   #5, r3
  FFF621D8  EF61              mov.l   r6, r1
  FFF621DA  7F8F              smovf
  FFF621DC  3F6602            rtsd    #8, r6-r6
loc_FFF621DF:
  ; XREF IN: 0xFFF621CB(Code_Near_Jump)
  FFF621DF  EF35              mov.l   r3, r5
  FFF621E1  751564            mul     #64h, r5 ; 'd'
  FFF621E4  FD7885FF00        div     #0FFh, r5
  FFF621E9  5B52              movu.b  r5, r2
  FFF621EB  EF01              mov.l   sp, r1
  FFF621ED  05F587FB          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF621F1  6040              sub     #4, sp
  FFF621F3  F8090201          mov.w   #102h, 8+var_8[sp]
  FFF621F7  710104            add     #8+var_4, sp, r1
  FFF621FA  6634              mov.l   #3, r4
  FFF621FC  6603              mov.l   #0, r3
  FFF621FE  EF62              mov.l   r6, r2
  FFF62200  057E2EFC          bsr.a   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF62204  6240              add     #4, sp
  FFF62206  3C6325            mov.b   #25h, 3[r6] ; '%'
  FFF62209  3C6420            mov.b   #20h, 4[r6] ; ' '
  FFF6220C  3F6602            rtsd    #8, r6-r6
