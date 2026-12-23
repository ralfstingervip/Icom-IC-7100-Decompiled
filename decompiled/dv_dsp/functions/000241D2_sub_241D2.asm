; ============================================================================
; Function: sub_241D2
; Address:  0x000241D2 - 0x00024241 (size=111 bytes, chunks=1)
; Callers (22):
;   <- 0x0002017E (sub_20144) [Code_Near_Call]
;   <- 0x000201DA (sub_20144) [Code_Near_Call]
;   <- 0x0002028C (sub_201FE) [Code_Near_Call]
;   <- 0x00020347 (sub_202B2) [Code_Near_Call]
;   <- 0x0002035B (sub_202B2) [Code_Near_Call]
;   <- 0x00020404 (sub_2036D) [Code_Near_Call]
;   <- 0x0002046D (sub_2036D) [Code_Near_Call]
;   <- 0x000204B7 (sub_2036D) [Code_Near_Call]
;   <- 0x000204CB (sub_2036D) [Code_Near_Call]
;   <- 0x00020601 (sub_20500) [Code_Near_Call]
;   <- 0x00020663 (sub_20500) [Code_Near_Call]
;   <- 0x000206D8 (sub_20500) [Code_Near_Call]
;   <- 0x0002074E (sub_20500) [Code_Near_Call]
;   <- 0x00020843 (sub_20500) [Code_Near_Call]
;   <- 0x000209FC (sub_20981) [Code_Near_Call]
;   <- 0x00020CD6 (sub_20B31) [Code_Near_Call]
;   <- 0x00021A29 (sub_219F2) [Code_Near_Call]
;   <- 0x00021A50 (sub_219F2) [Code_Near_Call]
;   <- 0x00023227 (sub_231C1) [Code_Near_Call]
;   <- 0x00024292 (sub_24241) [Code_Near_Call]
;   <- 0x0002649B (sub_263DC) [Code_Near_Call]
;   <- 0x000264BE (sub_263DC) [Code_Near_Call]
; ============================================================================

sub_241D2:
  ; XREF IN: 0x0002017E(Code_Near_Call), 0x000201DA(Code_Near_Call), 0x0002028C(Code_Near_Call), 0x00020347(Code_Near_Call), 0x0002035B(Code_Near_Call), 0x00020404(Code_Near_Call), 0x0002046D(Code_Near_Call), 0x000204B7(Code_Near_Call), ... (+14)
  000241D2  5066              psh     T2
  000241D4  2256              mov     T1, T2
  000241D6  3C00              mov     #0, AC0
  000241D8  2395              || mov AR1, T1
  000241DA  760020B8          mov     #20h, AR3
  000241DE  2769              || sub T2, AR1
  000241E0  124001            cmp     T0 == AC0, TC2
  000241E3  1298B0            cmp     AR1 >= AR3, TC1
  000241E6  047841            bcc     loc_2422C, TC1 | TC2  ; XREF OUT: 0x0002422C:loc_2422C
  000241E9  3599              || neg AR1
  000241EB  128001            cmp     AR0 == AC0, TC2
  000241EE  1298B0            cmp     AR1 >= AR3, TC1
  000241F1  636B              bcc     loc_241FC, !TC1 & !TC2  ; XREF OUT: 0x000241FC:loc_241FC
  000241F3  135460            || cmp T1 < T2, TC1
  000241F6  C641              mov     T2, *AR2
  000241F8  5062              pop     T2
  000241FA  4804              ret
loc_241FC:
  ; XREF IN: 0x000241F1(Code_Near_Jump)
  000241FC  7B000195          add     #1, T1, AR1
  00024200  7B000196          add     #1, T2, AR1
  00024204  9EE4              xccpart TC1
  00024206  2696              sub     AR1, T2
  00024208  5240              mov     T0, hi(AC0)
  0002420A  5C49              sfts    AC0, T2, AC1
  0002420C  2795              || sub AR1, T1
  0002420E  5280              mov     AR0, hi(AC0)
  00024210  5C05              sfts    AC0, T1
  00024212  2410              add     AC1, AC0
  00024214  3D05              || mov #0, T1
  00024216  100910            mant    AC0, AC0
  00024219  9F90              xccpart AC0 != #0
  0002421B  2459              add     T1, AR1
  0002421D  E64100            mov     #0, *AR2
  00024220  450B              || mov hi(AC0), AR3
  00024222  C941              mov     AR1, *AR2
  00024224  9E1B              || xcc AR3 != #0
  00024226  4404              mov     hi(AC0), T0
  00024228  5062              pop     T2
  0002422A  4804              ret
loc_2422C:
  ; XREF IN: 0x000241E6(Code_Near_Jump)
  0002422C  C541              mov     T1, *AR2
  0002422E  9E18              || xcc AR0 != #0
  00024230  2284              mov     AR0, T0
  00024232  9E98              xccpart AR0 != #0
  00024234  E64100            mov     #0, *AR2
  00024237  9E08              || xcc AR0 == #0
  00024239  3C04              mov     #0, T0
  0002423B  9E88              xccpart AR0 == #0
  0002423D  5062              pop     T2
  0002423F  4804              ret
