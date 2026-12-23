; ============================================================================
; Function: sub_243B8
; Address:  0x000243B8 - 0x00024488 (size=208 bytes, chunks=1)
; Callees (2):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
;   -> 0x00024241 (sub_24241) [Code_Near_Call]
; ============================================================================

sub_243B8:
  000243B8  3876              psh     T3, T2
  000243BA  50D5              pshboth XAR5
  000243BC  50E5              pshboth XAR6
  000243BE  4EFF              aadd    #-1, SP
  000243C0  EC41DE            amar    *AR2, XAR5
  000243C3  3C0A              mov     #0, AR2
  000243C5  9ED8              xccpart AR0 >= #0
  000243C7  3C2A              mov     #2, AR2
  000243C9  9EA8              xccpart AR0 < #0
  000243CB  EC00A0            bset    @0, AR2
  000243CE  9EA4              xccpart T0 < #0
  000243D0  041820            bcc     loc_243F3, AR0 != #0  ; XREF OUT: 0x000243F3:loc_243F3
  000243D3  EC00A8            btst    @0, AR2, TC1
  000243D6  046410            bcc     loc_243E9, TC1  ; XREF OUT: 0x000243E9:loc_243E9
  000243D9  6414              bcc     loc_243E3, T0 != #0  ; XREF OUT: 0x000243E3:loc_243E3
  000243DB  E60000            mov     #0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000243DE  060097            b       loc_2447A  ; XREF OUT: 0x0002447A:loc_2447A
  000243E1  3D04              || mov #0, T0
loc_243E3:
  ; XREF IN: 0x000243D9(Code_Near_Jump)
  000243E3  76648848          mov     #6488h, T0
  000243E7  4A04              b       loc_243ED  ; XREF OUT: 0x000243ED:loc_243ED
loc_243E9:
  ; XREF IN: 0x000243D6(Code_Near_Jump)
  000243E9  769B7848          mov     #-6488h, T0
loc_243ED:
  ; XREF IN: 0x000243E7(Code_Near_Jump)
  000243ED  E60001            mov     #1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000243F0  060087            b       loc_2447A  ; XREF OUT: 0x0002447A:loc_2447A
loc_243F3:
  ; XREF IN: 0x000243D0(Code_Near_Jump)
  000243F3  04141A            bcc     loc_24410, T0 != #0  ; XREF OUT: 0x00024410:loc_24410
  000243F6  EC02A8            btst    @1, AR2, TC1
  000243F9  3C04              mov     #0, T0
  000243FB  9EF4              xccpart !TC1
  000243FD  E60000            mov     #0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00024400  9E74              || xcc !TC1
  00024402  76648848          mov     #6488h, T0
  00024406  9EE4              xccpart TC1
  00024408  E60002            mov     #2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002440B  9E64              || xcc TC1
  0002440D  06006A            b       loc_2447A  ; XREF OUT: 0x0002447A:loc_2447A
loc_24410:
  ; XREF IN: 0x000243F3(Code_Near_Jump)
  00024410  3C2A              mov     #2, AR2
  00024412  23AB              || mov AR2, AR3
  00024414  12B0A0            cmp     AR3 == AR2, TC1
  00024417  046419            bcc     loc_24433, TC1  ; XREF OUT: 0x00024433:loc_24433
  0002441A  3C3A              mov     #3, AR2
  0002441C  12B0A0            cmp     AR3 == AR2, TC1
  0002441F  3C07              mov     #0, T3
  00024421  9EF4              xccpart !TC1
  00024423  3C0E              mov     #0, AR6
  00024425  9EF4              xccpart !TC1
  00024427  3C27              mov     #2, T3
  00024429  9EE4              xccpart TC1
  0002442B  769B78E8          mov     #-6488h, AR6
  0002442F  9EE4              xccpart TC1
  00024431  4A06              b       loc_24439  ; XREF OUT: 0x00024439:loc_24439
loc_24433:
  ; XREF IN: 0x00024417(Code_Near_Jump)
  00024433  3C27              mov     #2, T3
  00024435  766488E8          mov     #6488h, AR6
loc_24439:
  ; XREF IN: 0x00024431(Code_Near_Jump)
  00024439  5280              mov     AR0, hi(AC0)
  0002443B  100920            mant    AC0, AC0
  0002443E  5240              mov     T0, hi(AC0)
  00024440  4508              || mov hi(AC0), AR0
  00024442  2469              add     T2, AR1
  00024444  100920            mant    AC0, AC0
  00024447  2465              add     T2, T1
  00024449  2254              mov     T1, T0
  0002444B  2285              mov     AR0, T1
  0002444D  2298              mov     AR1, AR0
  0002444F  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00024452  08FCFD            call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00024455  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00024458  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  0002445A  08FDE4            call    sub_24241  ; XREF OUT: 0x00024241:sub_24241
  0002445D  D80057            sub     T3, IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  00024460  4215              sub     #1, T1
  00024462  5240              mov     T0, hi(AC0)
  00024464  5C45              sfts    AC0, T1, AC1
  00024466  52E0              mov     AR6, hi(AC0)
  00024468  10053F            sfts    AC0, #-1
  0002446B  2410              add     AC1, AC0
  0002446D  100910            mant    AC0, AC0
  00024470  2279              mov     T3, AR1
  00024472  2459              add     T1, AR1
  00024474  4019              add     #1, AR1
  00024476  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00024478  4404              mov     hi(AC0), T0
loc_2447A:
  ; XREF IN: 0x000243DE(Code_Near_Jump), 0x000243F0(Code_Near_Jump), 0x0002440D(Code_Near_Jump)
  0002447A  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  0002447C  C9A1              mov     AR1, *AR5
  0002447E  4E01              aadd    #1, SP
  00024480  50E4              popboth XAR6
  00024482  50D4              popboth XAR5
  00024484  3A76              pop     T3, T2
  00024486  4804              ret
