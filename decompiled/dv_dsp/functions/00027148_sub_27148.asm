; ============================================================================
; Function: sub_27148
; Address:  0x00027148 - 0x000271C8 (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0x0002735E (sub_27260) [Code_Near_Call]
; ============================================================================

sub_27148:
  ; XREF IN: 0x0002735E(Code_Near_Call)
  00027148  24B5              add     AR3, T1
  0002714A  4025              add     #2, T1
  0002714C  3C10              mov     #1, AC0
  0002714E  3976              || psh T3, T2
  00027150  5C05              sfts    AC0, T1
  00027152  3D07              || mov #0, T3
  00027154  2840              and     T0, AC0
  00027156  51D5              || pshboth XAR5
  00027158  2206              mov     AC0, T2
loc_2715A:
  ; XREF IN: 0x000271BD(Code_Near_Jump)
  0002715A  040652            bcc     loc_271AF, T2 == #0  ; XREF OUT: 0x000271AF:loc_271AF
  0002715D  7B00025B          add     #2, AR3, T1
  00027161  3C10              mov     #1, AC0
  00027163  5C05              sfts    AC0, T1
  00027165  2840              and     T0, AC0
  00027167  220C              mov     AC0, AR4
  00027169  040C43            bcc     loc_271AF, AR4 == #0  ; XREF OUT: 0x000271AF:loc_271AF
  0002716C  EC41CE            amar    *AR2, XAR4
  0002716F  761127D8          mov     #1127h, AR5
  00027173  1470C0            aadd    T3, AR4
  00027176  A581              mov     *AR4, T1
  00027178  1254D0            cmp     T1 < AR5, TC1
  0002717B  046423            bcc     loc_271A1, TC1  ; XREF OUT: 0x000271A1:loc_271A1
  0002717E  76199AD8          mov     #199Ah, AR5
  00027182  1254D0            cmp     T1 < AR5, TC1
  00027185  B021              mov     *AR1 << #16, AC0
  00027187  9E74              || xcc !TC1
  00027189  047425            bcc     loc_271B1, !TC1  ; XREF OUT: 0x000271B1:loc_271B1
  0002718C  A081              mov     *AR4, AC0
  0002718E  10450D            sfts    AC0, #13, AC1
  00027191  10430F            add     AC0 << #15, AC1
  00027194  101503            sfts    AC1, #3, AC0
  00027197  100500            sfts    AC0, #0
  0002719A  4763              || bset FRCT
  0002719C  D32100            mpym    *AR1, AC0
  0002719F  4A10              b       loc_271B1  ; XREF OUT: 0x000271B1:loc_271B1
loc_271A1:
  ; XREF IN: 0x0002717B(Code_Near_Jump)
  000271A1  7AAB860A          mov     #-547Ah << #16, AC0
  000271A5  100700            sftl    AC0, #0
  000271A8  4762              || bclr FRCT
  000271AA  D32100            mpym    *AR1, AC0
  000271AD  4A02              b       loc_271B1  ; XREF OUT: 0x000271B1:loc_271B1
loc_271AF:
  ; XREF IN: 0x0002715A(Code_Near_Jump), 0x00027169(Code_Near_Jump)
  000271AF  B021              mov     *AR1 << #16, AC0
loc_271B1:
  ; XREF IN: 0x00027189(Code_Near_Jump), 0x0002719F(Code_Near_Jump), 0x000271AD(Code_Near_Jump)
  000271B1  4017              add     #1, T3
  000271B3  3C8C              mov     #8, AR4
  000271B5  B423              amar    *AR1+
  000271B7  1374C0            || cmp T3 < AR4, TC1
  000271BA  EB0308            mov     AC0, dbl(*AR0+)
  000271BD  04649A            bcc     loc_2715A, TC1  ; XREF OUT: 0x0002715A:loc_2715A
  000271C0  50D4              popboth XAR5
  000271C2  3A76              pop     T3, T2
  000271C4  4662              bclr    FRCT
  000271C6  4804              ret
