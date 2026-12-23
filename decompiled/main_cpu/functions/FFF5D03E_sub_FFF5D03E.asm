; ============================================================================
; Function: sub_FFF5D03E
; Address:  0xFFF5D03E - 0xFFF5D0D0 (size=146 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF5D367 (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D3F1 (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5F493 (sub_FFF5F3E3) [Code_Near_Call]
;   <- 0xFFF6090A (sub_FFF60775) [Code_Near_Call]
;   <- 0xFFF60AAA (sub_FFF60775) [Code_Near_Call]
;   <- 0xFFF628C8 (sub_FFF628B7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7AB17 (sub_FFF7AB17) [Code_Near_Call]
; ============================================================================

sub_FFF5D03E:
  ; XREF IN: 0xFFF5D367(Code_Near_Call), 0xFFF5D3F1(Code_Near_Call), 0xFFF5F493(Code_Near_Call), 0xFFF6090A(Code_Near_Call), 0xFFF60AAA(Code_Near_Call), 0xFFF628C8(Code_Near_Call)
  FFF5D03E  6E67              pushm   r6-r7
  FFF5D040  6080              sub     #8, sp
  FFF5D042  EF27              mov.l   r2, r7
  FFF5D044  A8A2              mov.l   8[r2], r2
  FFF5D046  754314            mov.l   #14h, r3
  FFF5D049  EF16              mov.l   r1, r6
  FFF5D04B  7F8F              smovf
  FFF5D04D  EF02              mov.l   sp, r2
  FFF5D04F  99F5              mov.w   0Ch[r7], r5
  FFF5D051  8565              mov.b   r5, 14h[r6]
  FFF5D053  AA7D              mov.l   24h[r7], r5
  FFF5D055  856D              mov.b   r5, 15h[r6]
  FFF5D057  E5760506          mov.l   14h[r7], 18h[r6]
  FFF5D05B  E576070B          mov.l   1Ch[r7], 2Ch[r6]
  FFF5D05F  A9F9              mov.l   1Ch[r7], r1
  FFF5D061  05B6DA01          bsr.a   sub_FFF7AB17  ; XREF OUT: 0xFFF7AB17:sub_FFF7AB17
  FFF5D065  C40624            mov.b   8+var_8[sp], 24h[r6]
  FFF5D068  C5060125          mov.b   8+var_7[sp], 25h[r6]
  FFF5D06C  C5060226          mov.b   8+var_6[sp], 26h[r6]
  FFF5D070  C5060328          mov.b   8+var_5[sp], 28h[r6]
  FFF5D074  C5060429          mov.b   8+var_4[sp], 29h[r6]
  FFF5D078  C5060527          mov.b   8+var_3[sp], 27h[r6]
  FFF5D07C  988B              mov.w   8+var_2[sp], r3
  FFF5D07E  754F64            mov.l   #64h, r15 ; 'd'
  FFF5D081  EF35              mov.l   r3, r5
  FFF5D083  FC23F5            div     r15, r5
  FFF5D086  4FF5              mul     r15, r5
  FFF5D088  4353              sub     r5, r3
  FFF5D08A  C7632A            mov.b   r3, 2Ah[r6]
  FFF5D08D  988C              mov.w   8+var_2[sp], r4
  FFF5D08F  EF02              mov.l   sp, r2
  FFF5D091  FC23F4            div     r15, r4
  FFF5D094  C7642B            mov.b   r4, 2Bh[r6]
  FFF5D097  A9F1              mov.l   18h[r7], r1
  FFF5D099  057EDA01          bsr.a   sub_FFF7AB17  ; XREF OUT: 0xFFF7AB17:sub_FFF7AB17
  FFF5D09D  C4061C            mov.b   8+var_8[sp], 1Ch[r6]
  FFF5D0A0  C506011D          mov.b   8+var_7[sp], 1Dh[r6]
  FFF5D0A4  C506021E          mov.b   8+var_6[sp], 1Eh[r6]
  FFF5D0A8  C5060320          mov.b   8+var_5[sp], 20h[r6]
  FFF5D0AC  C5060421          mov.b   8+var_4[sp], 21h[r6]
  FFF5D0B0  C506051F          mov.b   8+var_3[sp], 1Fh[r6]
  FFF5D0B4  988B              mov.w   8+var_2[sp], r3
  FFF5D0B6  754F64            mov.l   #64h, r15 ; 'd'
  FFF5D0B9  EF34              mov.l   r3, r4
  FFF5D0BB  FC23F4            div     r15, r4
  FFF5D0BE  4FF4              mul     r15, r4
  FFF5D0C0  4343              sub     r4, r3
  FFF5D0C2  C76322            mov.b   r3, 22h[r6]
  FFF5D0C5  988C              mov.w   8+var_2[sp], r4
  FFF5D0C7  FC23F4            div     r15, r4
  FFF5D0CA  C76423            mov.b   r4, 23h[r6]
  FFF5D0CD  3F6704            rtsd    #10h, r6-r7
