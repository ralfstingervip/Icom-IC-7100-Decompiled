; ============================================================================
; Function: sub_FFF322FB
; Address:  0xFFF322FB - 0xFFF32378 (size=125 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2F487 (sub_FFF2F3DC) [Code_Near_Call]
;   <- 0xFFF32387 (sub_FFF32378) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9C92D: ' 100'
;   0xFFF9C941: '2500'
; ============================================================================

sub_FFF322FB:
  ; XREF IN: 0xFFF2F487(Code_Near_Call), 0xFFF32387(Code_Near_Call)
  FFF322FB  6E68              pushm   r6-r8
  FFF322FD  60C0              sub     #0Ch, sp
  FFF322FF  EF36              mov.l   r3, r6
  FFF32301  EF17              mov.l   r1, r7
  FFF32303  5B28              movu.b  r2, r8
  FFF32305  EF01              mov.l   sp, r1
  FFF32307  66B3              mov.l   #0Bh, r3
  FFF32309  754220            mov.l   #20h, r2 ; ' '
  FFF3230C  7F88              sstr.b
  FFF3230E  FB222DC9F9FF      mov.l   #a100, r2; " 100"  ; XREF OUT: 0xFFF9C92D:a100
  FFF32314  EC64              mov.l   [r6], r4
  FFF32316  EF01              mov.l   sp, r1
  FFF32318  5845              movu.b  [r4], r5
  FFF3231A  6355              mul     #5, r5
  FFF3231C  4B52              add     r5, r2
  FFF3231E  05E987FE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF32322  3C0514            mov.b   #14h, 0Ch+var_7[sp]
  FFF32325  AA64              mov.l   20h[r6], r4
  FFF32327  FB2241C9F9FF      mov.l   #a2500, r2; "2500"  ; XREF OUT: 0xFFF9C941:a2500
  FFF3232D  5845              movu.b  [r4], r5
  FFF3232F  710107            add     #0Ch+var_5, sp, r1
  FFF32332  6355              mul     #5, r5
  FFF32334  4B52              add     r5, r2
  FFF32336  05D187FE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF3233A  EF83              mov.l   r8, r3
  FFF3233C  EF71              mov.l   r7, r1
  FFF3233E  754220            mov.l   #20h, r2 ; ' '
  FFF32341  7F88              sstr.b
  FFF32343  EF02              mov.l   sp, r2
  FFF32345  66B3              mov.l   #0Bh, r3
  FFF32347  EF71              mov.l   r7, r1
  FFF32349  7F8F              smovf
  FFF3234B  EF71              mov.l   r7, r1
  FFF3234D  EF82              mov.l   r8, r2
  FFF3234F  051B90FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF32353  EF12              mov.l   r1, r2
  FFF32355  66F4              mov.l   #0Fh, r4
  FFF32357  754330            mov.l   #30h, r3 ; '0'
  FFF3235A  EF71              mov.l   r7, r1
  FFF3235C  05F75CFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32360  EF71              mov.l   r7, r1
  FFF32362  EF82              mov.l   r8, r2
  FFF32364  050690FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF32368  EF12              mov.l   r1, r2
  FFF3236A  6644              mov.l   #4, r4
  FFF3236C  754320            mov.l   #20h, r3 ; ' '
  FFF3236F  EF71              mov.l   r7, r1
  FFF32371  05E25CFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF32375  3F6806            rtsd    #18h, r6-r8
