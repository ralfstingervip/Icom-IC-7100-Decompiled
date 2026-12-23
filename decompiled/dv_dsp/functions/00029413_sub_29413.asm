; ============================================================================
; Function: sub_29413
; Address:  0x00029413 - 0x000294C5 (size=178 bytes, chunks=1)
; Callers (2):
;   <- 0x000294DF (sub_294C5) [Code_Near_Call]
;   <- 0x00029510 (sub_294E6) [Code_Near_Call]
; Callees (1):
;   -> 0x0002400E (sub_2400E) [Code_Near_Call]
; ============================================================================

sub_29413:
  ; XREF IN: 0x000294DF(Code_Near_Call), 0x00029510(Code_Near_Call)
  00029413  3876              psh     T3, T2
  00029415  50D5              pshboth XAR5
  00029417  2240              mov     T0, AC0
  00029419  104505            sfts    AC0, #5, AC1
  0002941C  EC21DE            amar    *AR1, XAR5
  0002941F  2319              || mov AC1, AR1
  00029421  5091              sftl    AR1, #-1
  00029423  2291              mov     AR1, AC1
  00029425  2356              || mov T1, T2
  00029427  7C400051          sub     #4000h, AC1, T1
  0002942B  5251              mov     T1, hi(AC1)
  0002942D  5854              mpy     T1, AC1
  0002942F  441B              mov     hi(AC1), AR3
  00029431  52B1              mov     AR3, hi(AC1)
  00029433  5854              mpy     T1, AC1
  00029435  4417              mov     hi(AC1), T3
  00029437  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  0002943A  5271              mov     T3, hi(AC1)
  0002943C  5854              mpy     T1, AC1
  0002943E  100535            sfts    AC0, #-11
  00029441  4514              || mov hi(AC1), T0
  00029443  52B1              mov     AR3, hi(AC1)
  00029445  5242              mov     T0, hi(AC2)
  00029447  7956F950          mpyk    #56F9h, AC1
  0002944B  58A4              mpy     T1, AC2
  0002944D  797D7956          mack    T1, #7D79h, AC1
  00029451  7928305E          mack    T3, #2830h, AC1
  00029455  4525              || mov hi(AC2), T1
  00029457  790DEE52          mack    T0, #0DEEh, AC1
  0002945B  7903DD66          mack    T1, #3DDh, AC1, AC2
  0002945F  7A5A821A          mov     #5A82h << #16, AC1
  00029463  51F5              || pshboth XAR7
  00029465  2421              add     AC2, AC1
  00029467  2305              || mov AC0, T1
  00029469  42E5              sub     #0Eh, T1
  0002946B  4EFF              aadd    #-1, SP
  0002946D  5C15              sfts    AC1, T1, AC0
  0002946F  EC01FE            amar    *AR0, XAR7
  00029472  4507              || mov hi(AC0), T3
  00029474  7A04000A          mov     #400h << #16, AC0
  00029478  2374              || mov T3, T0
  0002947A  6C02400E          call    sub_2400E  ; XREF OUT: 0x0002400E:sub_2400E
  0002947E  766BCAA8          mov     #6BCAh, AR2
  00029482  2309              || mov AC0, AR1
  00029484  12A490            cmp     AR2 < AR1, TC1
  00029487  66E4              bcc     loc_29496, TC1  ; XREF OUT: 0x00029496:loc_29496
  00029489  76109A98          mov     #109Ah, AR1
  0002948D  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00029490  2E90              max     AR1, AC0
  00029492  C0E1              mov     AC0, *AR7
  00029494  4A04              b       loc_2949A  ; XREF OUT: 0x0002949A:loc_2949A
loc_29496:
  ; XREF IN: 0x00029487(Code_Near_Jump)
  00029496  FBE16BCA          mov     #6BCAh, *AR7
loc_2949A:
  ; XREF IN: 0x00029494(Code_Near_Jump)
  0002949A  5270              mov     T3, hi(AC0)
  0002949C  4763              || bset FRCT
  0002949E  5808              mpy     T2, AC0
  000294A0  100538            sfts    AC0, #-8
  000294A3  760038A8          mov     #38h, AR2
  000294A7  4509              || mov hi(AC0), AR1
  000294A9  12A490            cmp     AR2 < AR1, TC1
  000294AC  6464              bcc     loc_294B6, TC1  ; XREF OUT: 0x000294B6:loc_294B6
  000294AE  3C9A              mov     #9, AR2
  000294B0  2EA9              max     AR2, AR1
  000294B2  C9A1              mov     AR1, *AR5
  000294B4  4A03              b       loc_294B9  ; XREF OUT: 0x000294B9:loc_294B9
loc_294B6:
  ; XREF IN: 0x000294AC(Code_Near_Jump)
  000294B6  E6A138            mov     #38h, *AR5
loc_294B9:
  ; XREF IN: 0x000294B4(Code_Near_Jump)
  000294B9  4E01              aadd    #1, SP
  000294BB  50F4              popboth XAR7
  000294BD  50D4              popboth XAR5
  000294BF  3A76              pop     T3, T2
  000294C1  4662              bclr    FRCT
  000294C3  4804              ret
