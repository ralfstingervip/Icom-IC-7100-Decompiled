; ============================================================================
; Function: sub_27573
; Address:  0x00027573 - 0x000276E2 (size=367 bytes, chunks=1)
; Callees (5):
;   -> 0x00027400 (sub_27400) [Code_Near_Call]
;   -> 0x000279B2 (sub_279B2) [Code_Near_Call]
;   -> 0x00027A8E (sub_27A8E) [Code_Near_Call]
;   -> 0x00027AF4 (sub_27AF4) [Code_Near_Call]
;   -> 0x00027B5D (sub_27B5D) [Code_Near_Call]
; ============================================================================

sub_27573:
  00027573  3876              psh     T3, T2
  00027575  50D5              pshboth XAR5
  00027577  50E5              pshboth XAR6
  00027579  50F5              pshboth XAR7
  0002757B  7A55550A          mov     #5555h << #16, AC0
  0002757F  23C6              || mov AR4, T2
  00027581  7E555500          or      #5555h, AC0, AC0
  00027585  2347              || mov T0, T3
  00027587  4EDA              aadd    #-26h, SP
  00027589  EC21FE            amar    *AR1, XAR7
  0002758C  23BC              || mov AR3, AR4
  0002758E  C642              mov     T2, T1  ; XREF OUT: 0x00000042:MMR_T1
  00027590  3D0B              || mov #0, AR3
  00027592  EDF918            mov     dbl(*AR7(short(#4))), AC1
  00027595  23C6              || mov AR4, T2
  00027597  7B00024C          add     #2, AR4, T0
  0002759B  2656              sub     T1, T2
  0002759D  2910              || and AC1, AC0
  0002759F  3C1B              mov     #1, AR3
  000275A1  9E80              xccpart AC0 == #0
  000275A3  4026              add     #2, T2
  000275A5  3CF0              mov     #0Fh, AC0
  000275A7  5C09              sfts    AC0, T2
  000275A9  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  000275AC  10053E            sfts    AC0, #-2
  000275AF  B04B              mov     *AR2(T0) << #16, AC0
  000275B1  2306              || mov AC0, T2
  000275B3  7B00034C          add     #3, AR4, T0
  000275B7  EC01DE            amar    *AR0, XAR5
  000275BA  B04B              mov     *AR2(T0) << #16, AC0
  000275BC  11453F            || sfts AC0, #-1, AC1
  000275BF  10053F            sfts    AC0, #-1
  000275C2  2369              || mov T2, AR1
  000275C4  2879              and     T3, AR1
  000275C6  2510              || add AC1, AC0
  000275C8  BC44              mov     hi(AC0), T2  ; XREF OUT: 0x00000044:MMR_T2
  000275CA  3D02              || mov #0, AC2
  000275CC  041918            bcc     loc_275E7, AR1 != #0  ; XREF OUT: 0x000275E7:loc_275E7
  000275CF  7B00014C          add     #1, AR4, T0
  000275D3  B04B              mov     *AR2(T0) << #16, AC0
  000275D5  10053F            sfts    AC0, #-1
  000275D8  2410              add     AC1, AC0
  000275DA  76F800A8          mov     #-800h, AR2
  000275DE  4509              || mov hi(AC0), AR1
  000275E0  1298A0            cmp     AR1 >= AR2, TC1
  000275E3  3C12              mov     #1, AC2
  000275E5  9EF4              xccpart !TC1
loc_275E7:
  ; XREF IN: 0x000275CC(Code_Near_Jump)
  000275E7  3C29              mov     #2, AR1
  000275E9  26C9              sub     AR4, AR1
  000275EB  2290              mov     AR1, AC0
  000275ED  ECA1EE            amar    *AR5, XAR6
  000275F0  114505            || sfts AC0, #5, AC1
  000275F3  90D0              mov     XAR5, AC0
  000275F5  14C0E2            asub    AR4, AR6
  000275F8  2510              || add AC1, AC0
  000275FA  900C              mov     AC0, XAR4
  000275FC  B4CF00C4          amar    *+AR6(#0C4h)
  00027600  A4AD0021          mov     *AR5(#21h), T0
  00027604  B403              amar    *AR0+
  00027606  8AC1              mov     *AR6, T1
  00027608  C51C62            || aadd #62h, AR4
  0002760B  90C0              mov     XAR4, AC0
  0002760D  EB4808            mov     AC0, dbl(AC2L)  ; XREF OUT: 0x00000048:MMR_AC2L
  00027610  232A              || mov AC2, AR2
  00027612  ED489F            mov     dbl(AC2L), XAR1  ; XREF OUT: 0x00000048:MMR_AC2L
  00027615  08FDE8            call    sub_27400  ; XREF OUT: 0x00027400:sub_27400
  00027618  C4AD0021          mov     T0, *AR5(#21h)
  0002761C  ECA19E            amar    *AR5, XAR1
  0002761F  ED48AF            mov     dbl(AC2L), XAR2  ; XREF OUT: 0x00000048:MMR_AC2L
  00027622  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00027625  A4AD0021          mov     *AR5(#21h), T0
  00027629  EDF908            mov     dbl(*AR7(short(#4))), AC0
  0002762C  A5C1              mov     *AR6, T1
  0002762E  B423              amar    *AR1+
  00027630  6C0279B2          call    sub_279B2  ; XREF OUT: 0x000279B2:sub_279B2
  00027634  ECA1AE            amar    *AR5, XAR2
  00027637  ECA19E            amar    *AR5, XAR1
  0002763A  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002763D  1442A4            aadd    #42h, AR2
  00027640  142294            aadd    #22h, AR1
  00027643  6C027A8E          call    sub_27A8E  ; XREF OUT: 0x00027A8E:sub_27A8E
  00027647  A944              mov     T2, AR1  ; XREF OUT: 0x00000044:MMR_T2
  00027649  5290              mov     AR1, hi(AC0)
  0002764B  4793              || bset SATD
  0002764D  3400              neg     AC0
  0002764F  100502            sfts    AC0, #2
  00027652  76400098          mov     #4000h, AR1
  00027656  4505              || mov hi(AC0), T1
  00027658  129450            cmp     AR1 < T1, TC1
  0002765B  3C09              mov     #0, AR1
  0002765D  9EF4              xccpart !TC1
  0002765F  2E95              max     AR1, T1
  00027661  9EF4              xccpart !TC1
  00027663  2269              mov     T2, AR1
  00027665  2879              and     T3, AR1
  00027667  76400058          mov     #4000h, T1
  0002766B  9EE4              xccpart TC1
  0002766D  040917            bcc     loc_27687, AR1 == #0  ; XREF OUT: 0x00027687:loc_27687
  00027670  4446              sfts    T2, #-1
  00027672  2876              and     T3, T2
  00027674  040621            bcc     loc_27698, T2 == #0  ; XREF OUT: 0x00027698:loc_27698
  00027677  7A85AE0A          mov     #-7A52h << #16, AC0
  0002767B  100700            sftl    AC0, #0
  0002767E  4792              || bclr SATD
  00027680  D3A100            mpym    *AR5, AC0
  00027683  4450              sfts    AC0, #1
  00027685  4A0C              b       loc_27693  ; XREF OUT: 0x00027693:loc_27693
loc_27687:
  ; XREF IN: 0x0002766D(Code_Near_Jump)
  00027687  7AF58C0A          mov     #-0A74h << #16, AC0
  0002768B  100700            sftl    AC0, #0
  0002768E  4792              || bclr SATD
  00027690  D3A100            mpym    *AR5, AC0
loc_27693:
  ; XREF IN: 0x00027685(Code_Near_Jump)
  00027693  100730            sftl    AC0, #-16
  00027696  C0A1              mov     AC0, *AR5
loc_27698:
  ; XREF IN: 0x00027674(Code_Near_Jump)
  00027698  A4A1              mov     *AR5, T0
  0002769A  76200098          mov     #2000h, AR1
  0002769E  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  000276A1  139440            || cmp AR1 < T0, TC1
  000276A4  76100098          mov     #1000h, AR1
  000276A8  9EF4              xccpart !TC1
  000276AA  2E94              max     AR1, T0
  000276AC  76200048          mov     #2000h, T0
  000276B0  9EE4              xccpart TC1
  000276B2  C4A1              mov     T0, *AR5
  000276B4  EDF908            mov     dbl(*AR7(short(#4))), AC0
  000276B7  4792              || bclr SATD
  000276B9  6C027AF4          call    sub_27AF4  ; XREF OUT: 0x00027AF4:sub_27AF4
  000276BD  A942              mov     T1, AR1  ; XREF OUT: 0x00000042:MMR_T1
  000276BF  040914            bcc     loc_276D6, AR1 == #0  ; XREF OUT: 0x000276D6:loc_276D6
  000276C2  ECE18E            amar    *AR7, XAR0
  000276C5  A5FD              mov     *AR7(short(#6)), T1
  000276C7  EDF908            mov     dbl(*AR7(short(#4))), AC0
  000276CA  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  000276CD  8AF5              mov     *AR7(short(#2)), T0
  000276CF  841C08            || aadd #8, AR0
  000276D2  6C027B5D          call    sub_27B5D  ; XREF OUT: 0x00027B5D:sub_27B5D
loc_276D6:
  ; XREF IN: 0x000276BF(Code_Near_Jump)
  000276D6  4E26              aadd    #26h, SP
  000276D8  50F4              popboth XAR7
  000276DA  50E4              popboth XAR6
  000276DC  50D4              popboth XAR5
  000276DE  3A76              pop     T3, T2
  000276E0  4804              ret
