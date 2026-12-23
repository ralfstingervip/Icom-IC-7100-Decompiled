; ============================================================================
; Function: sub_FFF1746F
; Address:  0xFFF1746F - 0xFFF1753A (size=203 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF16294 (sub_FFF1623B) [Code_Near_Call]
;   <- 0xFFF162DE (sub_FFF1623B) [Code_Near_Call]
;   <- 0xFFF163CA (sub_FFF1632A) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF986D6: '!"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~'
;   0xFFF9869C: ' !"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~'
;   0xFFF98672: ' !"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~'
; ============================================================================

sub_FFF1746F:
  ; XREF IN: 0xFFF16294(Code_Near_Call), 0xFFF162DE(Code_Near_Call), 0xFFF163CA(Code_Near_Call)
  FFF1746F  7EA6              push.l  r6
  FFF17471  5B11              movu.b  r1, r1
  FFF17473  EF36              mov.l   r3, r6
  FFF17475  5F25              movu.w  r2, r5
  FFF17477  660F              mov.l   #0, r15
  FFF17479  755163            cmp     #63h, r1 ; 'c'
  FFF1747C  2B05              ble.b   loc_FFF17481  ; XREF OUT: 0xFFF17481:loc_FFF17481
  FFF1747E  38B700            bra.w   loc_FFF17535  ; XREF OUT: 0xFFF17535:loc_FFF17535
loc_FFF17481:
  ; XREF IN: 0xFFF1747C(Code_Near_Jump)
  FFF17481  75515D            cmp     #5Dh, r1 ; ']'
  FFF17484  2B6F              ble.b   loc_FFF174F3  ; XREF OUT: 0xFFF174F3:loc_FFF174F3
  FFF17486  75515F            cmp     #5Fh, r1 ; '_'
  FFF17489  2039              beq.b   loc_FFF174C2  ; XREF OUT: 0xFFF174C2:loc_FFF174C2
  FFF1748B  75515E            cmp     #5Eh, r1 ; '^'
  FFF1748E  202D              beq.b   loc_FFF174BB  ; XREF OUT: 0xFFF174BB:loc_FFF174BB
  FFF17490  755160            cmp     #60h, r1 ; '`'
  FFF17493  2015              beq.b   loc_FFF174A8  ; XREF OUT: 0xFFF174A8:loc_FFF174A8
  FFF17495  755520            cmp     #20h, r5 ; ' '
  FFF17498  2305              bltu.b  loc_FFF1749D  ; XREF OUT: 0xFFF1749D:loc_FFF1749D
  FFF1749A  389B00            bra.w   loc_FFF17535  ; XREF OUT: 0xFFF17535:loc_FFF17535
loc_FFF1749D:
  ; XREF IN: 0xFFF17498(Code_Near_Jump)
  FFF1749D  FB32D686F9FF      mov.l   #asc_FFF986D6, r3; "!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~"  ; XREF OUT: 0xFFF986D6:asc_FFF986D6
  FFF174A3  FEC534            movu.b  [r5, r3], r4
  FFF174A6  2E47              bra.b   loc_FFF174ED  ; XREF OUT: 0xFFF174ED:loc_FFF174ED
loc_FFF174A8:
  ; XREF IN: 0xFFF17493(Code_Near_Jump)
  FFF174A8  755521            cmp     #21h, r5 ; '!'
  FFF174AB  2305              bltu.b  loc_FFF174B0  ; XREF OUT: 0xFFF174B0:loc_FFF174B0
  FFF174AD  388800            bra.w   loc_FFF17535  ; XREF OUT: 0xFFF17535:loc_FFF17535
loc_FFF174B0:
  ; XREF IN: 0xFFF174AB(Code_Near_Jump)
  FFF174B0  FB329C86F9FF      mov.l   #asc_FFF9869C, r3; " !\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~"  ; XREF OUT: 0xFFF9869C:asc_FFF9869C
  FFF174B6  FEC534            movu.b  [r5, r3], r4
  FFF174B9  2E34              bra.b   loc_FFF174ED  ; XREF OUT: 0xFFF174ED:loc_FFF174ED
loc_FFF174BB:
  ; XREF IN: 0xFFF1748E(Code_Near_Jump)
  FFF174BB  755529            cmp     #29h, r5 ; ')'
  FFF174BE  2326              bltu.b  loc_FFF174E4  ; XREF OUT: 0xFFF174E4:loc_FFF174E4
  FFF174C0  2E75              bra.b   loc_FFF17535  ; XREF OUT: 0xFFF17535:loc_FFF17535
loc_FFF174C2:
  ; XREF IN: 0xFFF17489(Code_Near_Jump)
  FFF174C2  755529            cmp     #29h, r5 ; ')'
  FFF174C5  231F              bltu.b  loc_FFF174E4  ; XREF OUT: 0xFFF174E4:loc_FFF174E4
  FFF174C7  7155D7            add     #-29h, r5, r5
  FFF174CA  5F55              movu.w  r5, r5
  FFF174CC  76057A01          cmp     #17Ah, r5
  FFF174D0  2265              bgeu.b  loc_FFF17535  ; XREF OUT: 0xFFF17535:loc_FFF17535
  FFF174D2  FB42F786F9FF      mov.l   #unk_FFF986F7, r4  ; XREF OUT: 0xFFF986F7:unk_FFF986F7
  FFF174D8  6C15              shll    #1, r5
  FFF174DA  4B54              add     r5, r4
  FFF174DC  C046              mov.b   [r4], [r6]
  FFF174DE  C5460101          mov.b   1[r4], 1[r6]
  FFF174E2  2E51              bra.b   loc_FFF17533  ; XREF OUT: 0xFFF17533:loc_FFF17533
loc_FFF174E4:
  ; XREF IN: 0xFFF174BE(Code_Near_Jump), 0xFFF174C5(Code_Near_Jump)
  FFF174E4  FB327286F9FF      mov.l   #unk_FFF98672, r3  ; XREF OUT: 0xFFF98672:unk_FFF98672
  FFF174EA  FEC534            movu.b  [r5, r3], r4
loc_FFF174ED:
  ; XREF IN: 0xFFF174A6(Code_Near_Jump), 0xFFF174B9(Code_Near_Jump)
  FFF174ED  C364              mov.b   r4, [r6]
  FFF174EF  661F              mov.l   #1, r15
  FFF174F1  2E44              bra.b   loc_FFF17535  ; XREF OUT: 0xFFF17535:loc_FFF17535
loc_FFF174F3:
  ; XREF IN: 0xFFF17484(Code_Near_Jump)
  FFF174F3  FB221CE5F7FF      mov.l   #unk_FFF7E51C, r2  ; XREF OUT: 0xFFF7E51C:unk_FFF7E51C
  FFF174F9  6C41              shll    #4, r1
  FFF174FB  4B12              add     r1, r2
  FFF174FD  5824              movu.b  [r2], r4
  FFF174FF  4745              cmp     r4, r5
  FFF17501  2920              blt.b   loc_FFF17521  ; XREF OUT: 0xFFF17521:loc_FFF17521
  FFF17503  4345              sub     r4, r5
  FFF17505  5F53              movu.w  r5, r3
  FFF17507  06C52304          cmp     8[r2].uw, r3
  FFF1750B  282A              bge.b   loc_FFF17535  ; XREF OUT: 0xFFF17535:loc_FFF17535
  FFF1750D  A8AD              mov.l   0Ch[r2], r5
  FFF1750F  FDC134            shll    #1, r3, r4
  FFF17512  4B45              add     r4, r5
  FFF17514  C056              mov.b   [r5], [r6]
  FFF17516  A8AD              mov.l   0Ch[r2], r5
  FFF17518  6214              add     #1, r4
  FFF1751A  4B45              add     r4, r5
  FFF1751C  C45601            mov.b   [r5], 1[r6]
  FFF1751F  2E14              bra.b   loc_FFF17533  ; XREF OUT: 0xFFF17533:loc_FFF17533
loc_FFF17521:
  ; XREF IN: 0xFFF17501(Code_Near_Jump)
  FFF17521  FDC154            shll    #1, r5, r4
  FFF17524  A82D              mov.l   4[r2], r5
  FFF17526  4B45              add     r4, r5
  FFF17528  C056              mov.b   [r5], [r6]
  FFF1752A  A82D              mov.l   4[r2], r5
  FFF1752C  6214              add     #1, r4
  FFF1752E  4B45              add     r4, r5
  FFF17530  C45601            mov.b   [r5], 1[r6]
loc_FFF17533:
  ; XREF IN: 0xFFF174E2(Code_Near_Jump), 0xFFF1751F(Code_Near_Jump)
  FFF17533  662F              mov.l   #2, r15
loc_FFF17535:
  ; XREF IN: 0xFFF1747E(Code_Near_Jump), 0xFFF1749A(Code_Near_Jump), 0xFFF174AD(Code_Near_Jump), 0xFFF174C0(Code_Near_Jump), 0xFFF174D0(Code_Near_Jump), 0xFFF174F1(Code_Near_Jump), 0xFFF1750B(Code_Near_Jump)
  FFF17535  EFF1              mov.l   r15, r1
  FFF17537  3F6601            rtsd    #4, r6-r6
