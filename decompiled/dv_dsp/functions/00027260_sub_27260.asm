; ============================================================================
; Function: sub_27260
; Address:  0x00027260 - 0x0002739A (size=314 bytes, chunks=1)
; Callers (1):
;   <- 0x00022F21 (sub_22EE6) [Code_Near_Call]
; Callees (5):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
;   -> 0x0002AA2C (sub_2AA2C) [Code_Near_Call]
;   -> 0x000270E2 (sub_270E2) [Code_Near_Call]
;   -> 0x00027148 (sub_27148) [Code_Near_Call]
;   -> 0x000271C8 (sub_271C8) [Code_Near_Call]
; ============================================================================

sub_27260:
  ; XREF IN: 0x00022F21(Code_Near_Call)
  00027260  3876              psh     T3, T2
  00027262  90B0              mov     XAR3, AC0
  00027264  51D5              || pshboth XAR5
  00027266  50E5              pshboth XAR6
  00027268  2356              || mov T1, T2
  0002726A  50F5              pshboth XAR7
  0002726C  2367              || mov T2, T3
  0002726E  4EDE              aadd    #-22h, SP
  00027270  CC30              mov     AR4, SP  ; XREF OUT: 0x00000030:word_30
  00027272  2361              || mov T2, AC1
  00027274  D73077            sub     SP, T3  ; XREF OUT: 0x00000030:word_30
  00027277  115503            || sfts AC1, #3
  0002727A  2410              add     AC1, AC0
  0002727C  900F              mov     AC0, XAR7
  0002727E  2370              || mov T3, AC0
  00027280  108503            sfts    AC0, #3, AC2
  00027283  90A0              mov     XAR2, AC0
  00027285  2420              add     AC2, AC0
  00027287  EB3808            mov     AC0, dbl(REA0L)  ; XREF OUT: 0x00000038:dword_38
  0002728A  90A0              mov     XAR2, AC0
  0002728C  D630B6            add     SP, T2, AR3  ; XREF OUT: 0x00000030:word_30
  0002728F  7B000256          add     #2, T2, T1
  00027293  2510              || add AC1, AC0
  00027295  EB3C08            mov     AC0, dbl(XPC)  ; XREF OUT: 0x0000003C:dword_3C
  00027298  23B0              || mov AR3, AC0
  0002729A  104503            sfts    AC0, #3, AC1
  0002729D  90A0              mov     XAR2, AC0
  0002729F  C432              mov     T0, BK03  ; XREF OUT: 0x00000032:MMR_BK03
  000272A1  2510              || add AC1, AC0
  000272A3  EB4008            mov     AC0, dbl(T0)  ; XREF OUT: 0x00000040:MMR_T0
  000272A6  3D10              || mov #1, AC0
  000272A8  ED50EF            mov     dbl(AC3L), XAR6  ; XREF OUT: 0x00000050:MMR_AC3L
  000272AB  EB3495            mov     XAR1, dbl(BRC0)  ; XREF OUT: 0x00000034:MMR_BRC0
  000272AE  5D05              || sfts AC0, T1
  000272B0  D93200            and     BK03, AC0, AC0  ; XREF OUT: 0x00000032:MMR_BK03
  000272B3  A954              mov     AC3H, AR1  ; XREF OUT: 0x00000054:MMR_AC3G
  000272B5  230A              || mov AC0, AR2
  000272B7  EC01DE            amar    *AR0, XAR5
  000272BA  041A21            bcc     loc_272DE, AR2 != #0  ; XREF OUT: 0x000272DE:loc_272DE
  000272BD  761600A8          mov     #1600h, AR2
  000272C1  12A890            cmp     AR2 >= AR1, TC1
  000272C4  046417            bcc     loc_272DE, TC1  ; XREF OUT: 0x000272DE:loc_272DE
  000272C7  ED34BF            mov     dbl(BRC0), XAR3  ; XREF OUT: 0x00000034:MMR_BRC0
  000272CA  160079            mov     #7, BRC0
  000272CD  ECA1AE            amar    *AR5, XAR2
  000272D0  4B83              || rptblocal loc_272D5  ; XREF OUT: 0x000272D5:loc_272D5
  000272D2  E64300            mov     #0, *AR2+
loc_272D5:
  ; XREF IN: 0x000272D0(Data_Informational)
  000272D5  80E594            mov     *AR7+, *AR3+
  000272D8  E6C100            mov     #0, *AR6
  000272DB  060095            b       loc_27373  ; XREF OUT: 0x00027373:loc_27373
loc_272DE:
  ; XREF IN: 0x000272BA(Code_Near_Jump), 0x000272C4(Code_Near_Jump)
  000272DE  ECE19E            amar    *AR7, XAR1
  000272E1  3D84              || mov #8, T0
  000272E3  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  000272E7  3C25              mov     #2, T1
  000272E9  ECA18E            amar    *AR5, XAR0
  000272EC  3D84              || mov #8, T0
  000272EE  6C02AA2C          call    sub_2AA2C  ; XREF OUT: 0x0002AA2C:sub_2AA2C
  000272F2  20                nop
  000272F3  B0A1              mov     *AR5 << #16, AC0
  000272F5  4693              bset    SATD
  000272F7  11053F            || sfts AC0, #-1
  000272FA  B1B3              mov     *AR5(short(#1)) << #16, AC1
  000272FC  3500              || neg AC0
  000272FE  121400            cmp     AC1 < AC0, TC1
  00027301  3C09              mov     #0, AR1
  00027303  9EF4              xccpart !TC1
  00027305  E6C100            mov     #0, *AR6
  00027308  9EF4              xccpart !TC1
  0002730A  3C19              mov     #1, AR1
  0002730C  9EE4              xccpart TC1
  0002730E  C9C1              mov     AR1, *AR6
  00027310  9EE4              xccpart TC1
  00027312  EC20BE            amar    AR0, XAR3  ; XREF OUT: 0x00000020:MMR_AR0
  00027315  4D03              || rpt #3
  00027317  E66300            mov     #0, *AR3+
  0002731A  EC28BE            amar    AR4, XAR3  ; XREF OUT: 0x00000028:MMR_AR4
  0002731D  4D03              || rpt #3
  0002731F  C963              mov     AR1, *AR3+
  00027321  040629            bcc     loc_2734D, T2 == #0  ; XREF OUT: 0x0002734D:loc_2734D
  00027324  4692              bclr    SATD
  00027326  7B000257          add     #2, T3, T1
  0002732A  3C10              mov     #1, AC0
  0002732C  5C05              sfts    AC0, T1
  0002732E  D93200            and     BK03, AC0, AC0  ; XREF OUT: 0x00000032:MMR_BK03
  00027331  2209              mov     AC0, AR1
  00027333  040917            bcc     loc_2734D, AR1 == #0  ; XREF OUT: 0x0002734D:loc_2734D
  00027336  ED3C9F            mov     dbl(XPC), XAR1  ; XREF OUT: 0x0000003C:dword_3C
  00027339  ED38AF            mov     dbl(REA0L), XAR2  ; XREF OUT: 0x00000038:dword_38
  0002733C  ED40BF            mov     dbl(T0), XAR3  ; XREF OUT: 0x00000040:MMR_T0
  0002733F  A432              mov     BK03, T0  ; XREF OUT: 0x00000032:MMR_BK03
  00027341  A530              mov     SP, T1  ; XREF OUT: 0x00000030:word_30
  00027343  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00027346  236C              || mov T2, AR4
  00027348  08FD97            call    sub_270E2  ; XREF OUT: 0x000270E2:sub_270E2
  0002734B  4A14              b       loc_27361  ; XREF OUT: 0x00027361:loc_27361
loc_2734D:
  ; XREF IN: 0x00027321(Code_Near_Jump), 0x00027333(Code_Near_Jump)
  0002734D  ED3C9F            mov     dbl(XPC), XAR1  ; XREF OUT: 0x0000003C:dword_3C
  00027350  ED40AF            mov     dbl(T0), XAR2  ; XREF OUT: 0x00000040:MMR_T0
  00027353  A530              mov     SP, T1  ; XREF OUT: 0x00000030:word_30
  00027355  A432              mov     BK03, T0  ; XREF OUT: 0x00000032:MMR_BK03
  00027357  4792              || bclr SATD
  00027359  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002735C  236B              || mov T2, AR3
  0002735E  08FDE7            call    sub_27148  ; XREF OUT: 0x00027148:sub_27148
loc_27361:
  ; XREF IN: 0x0002734B(Code_Near_Jump)
  00027361  ED349F            mov     dbl(BRC0), XAR1  ; XREF OUT: 0x00000034:MMR_BRC0
  00027364  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00027367  EC20CE            amar    AR0, XAR4  ; XREF OUT: 0x00000020:MMR_AR0
  0002736A  ECE1BE            amar    *AR7, XAR3
  0002736D  ECA18E            amar    *AR5, XAR0
  00027370  08FE55            call    sub_271C8  ; XREF OUT: 0x000271C8:sub_271C8
loc_27373:
  ; XREF IN: 0x000272DB(Code_Near_Jump)
  00027373  160079            mov     #7, BRC0
  00027376  1407D4            aadd    #7, AR5
  00027379  3D00              || mov #0, AC0
  0002737B  764000A8          mov     #4000h, AR2
  0002737F  4B88              || rptblocal loc_27389  ; XREF OUT: 0x00027389:loc_27389
  00027381  A9A5              mov     *AR5-, AR1
  00027383  12A890            cmp     AR2 >= AR1, TC1
  00027386  110502            || sfts AC0, #2
loc_27389:
  ; XREF IN: 0x0002737F(Data_Informational)
  00027389  EC0000            bset    @0, AC0
  0002738C  9EF4              xccpart !TC1
  0002738E  4E22              aadd    #22h, SP
  00027390  50F4              popboth XAR7
  00027392  50E4              popboth XAR6
  00027394  50D4              popboth XAR5
  00027396  3A76              pop     T3, T2
  00027398  4804              ret
