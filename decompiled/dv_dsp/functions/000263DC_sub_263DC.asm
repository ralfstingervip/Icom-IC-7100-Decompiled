; ============================================================================
; Function: sub_263DC
; Address:  0x000263DC - 0x0002650F (size=307 bytes, chunks=1)
; Callers (1):
;   <- 0x0002661B (sub_265EF) [Code_Near_Call]
; Callees (3):
;   -> 0x000241D2 (sub_241D2) [Code_Near_Call]
;   -> 0x00024059 (sub_24059) [Code_Near_Call]
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_263DC:
  ; XREF IN: 0x0002661B(Code_Near_Call)
  000263DC  3876              psh     T3, T2
  000263DE  50D5              pshboth XAR5
  000263E0  50E5              pshboth XAR6
  000263E2  50F5              pshboth XAR7
  000263E4  4EF2              aadd    #-0Eh, SP
  000263E6  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000263E9  23BD              || mov AR3, AR5
  000263EB  C510              mov     T1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  000263ED  23A6              || mov AR2, T2
  000263EF  6D3D0110          bcc     loc_26503, AR5 <= #0  ; XREF OUT: 0x00026503:loc_26503
  000263F3  5240              mov     T0, hi(AC0)
  000263F5  4763              || bset FRCT
  000263F7  5840              mpy     T0, AC0, AC1
  000263F9  3D05              || mov #0, T1
  000263FB  105910            mant    AC1, AC1
  000263FE  9F91              xccpart AC1 != #0
  00026400  5260              mov     T2, hi(AC0)
  00026402  5808              mpy     T2, AC0
  00026404  3D07              || mov #0, T3
  00026406  100930            mant    AC0, AC0
  00026409  9F90              xccpart AC0 != #0
  0002640B  227A              mov     T3, AR2
  0002640D  4417              mov     hi(AC1), T3
  0002640F  580C              mpy     T3, AC0
  00026411  3D07              || mov #0, T3
  00026413  100930            mant    AC0, AC0
  00026416  9F90              xccpart AC0 != #0
  00026418  BC12              mov     hi(AC0), AC0H  ; XREF OUT: 0x00000012:MMR_AC0H
  0002641A  5340              || mov T0, hi(AC0)
  0002641C  5808              mpy     T2, AC0
  0002641E  3F8B              || mov #-8, AR3
  00026420  245B              add     T1, AR3
  00026422  3D05              || mov #0, T1
  00026424  100910            mant    AC0, AC0
  00026427  9F90              xccpart AC0 != #0
  00026429  BC16              mov     hi(AC0), AC1L  ; XREF OUT: 0x00000016:MMR_AC1L
  0002642B  2360              || mov T2, AC0
  0002642D  EB0C95            mov     XAR1, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00026430  110510            || sfts AC0, #16
  00026433  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026436  25AB              || add AR2, AR3
  00026438  247B              add     T3, AR3
  0002643A  3D00              || mov #0, AC0
  0002643C  7B001EAB          add     #1Eh, AR3, AR2
  00026440  CA14              mov     AR2, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  00026442  3DBA              || mov #0Bh, AR2
  00026444  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026447  255A              || add T1, AR2
  00026449  CA18              mov     AR2, AC1H  ; XREF OUT: 0x00000018:MMR_AC1H
  0002644B  908E              mov     XAR0, XAR6
loc_2644D:
  ; XREF IN: 0x000264FF(Code_Near_Jump)
  0002644D  ED0808            mov     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026450  4792              || bclr SATD
  00026452  7A00011A          mov     #1 << #16, AC1
  00026456  2410              add     AC1, AC0
  00026458  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002645B  4763              || bset FRCT
  0002645D  ED0002            sub     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00026460  3D07              || mov #0, T3
  00026462  100930            mant    AC0, AC0
  00026465  9F90              xccpart AC0 != #0
  00026467  5808              mpy     T2, AC0
  00026469  3D04              || mov #0, T0
  0002646B  100900            mant    AC0, AC0
  0002646E  9F90              xccpart AC0 != #0
  00026470  A914              mov     AC0G, AR1  ; XREF OUT: 0x00000014:MMR_AC0G
  00026472  C91A              mov     AR1, AC1G  ; XREF OUT: 0x0000001A:MMR_AC1G
  00026474  440F              mov     hi(AC0), AR7
  00026476  3DF9              || mov #0Fh, AR1
  00026478  EC1AAE            amar    AC1G, XAR2  ; XREF OUT: 0x0000001A:MMR_AC1G
  0002647B  52F0              mov     AR7, hi(AC0)
  0002647D  D31000            mpym    AC0L, AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00026480  2579              || add T3, AR1
  00026482  2449              add     T0, AR1
  00026484  7B001079          add     #10h, AR1, T3
  00026488  100810            exp     AC0, T1
  0002648B  2279              mov     T3, AR1
  0002648D  2659              sub     T1, AR1
  0002648F  5D05              || sfts AC0, T1
  00026491  A412              mov     AC0H, T0  ; XREF OUT: 0x00000012:MMR_AC0H
  00026493  4508              || mov hi(AC0), AR0
  00026495  A51A              mov     AC1G, T1  ; XREF OUT: 0x0000001A:MMR_AC1G
  00026497  4762              || bclr FRCT
  00026499  4249              sub     #4, AR1
  0002649B  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  0002649F  EC1A8E            amar    AC1G, XAR0  ; XREF OUT: 0x0000001A:MMR_AC1G
  000264A2  5240              mov     T0, hi(AC0)
  000264A4  6C024059          call    sub_24059  ; XREF OUT: 0x00024059:sub_24059
  000264A8  A91A              mov     AC1G, AR1  ; XREF OUT: 0x0000001A:MMR_AC1G
  000264AA  3D05              || mov #0, T1
  000264AC  100910            mant    AC0, AC0
  000264AF  9F90              xccpart AC0 != #0
  000264B1  EC1AAE            amar    AC1G, XAR2  ; XREF OUT: 0x0000001A:MMR_AC1G
  000264B4  A518              mov     AC1H, T1  ; XREF OUT: 0x00000018:MMR_AC1H
  000264B6  2559              || add T1, AR1
  000264B8  C91A              mov     AR1, AC1G  ; XREF OUT: 0x0000001A:MMR_AC1G
  000264BA  A416              mov     AC1L, T0  ; XREF OUT: 0x00000016:MMR_AC1L
  000264BC  4508              || mov hi(AC0), AR0
  000264BE  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  000264C2  EC1A9E            amar    AC1G, XAR1  ; XREF OUT: 0x0000001A:MMR_AC1G
  000264C5  52F0              mov     AR7, hi(AC0)
  000264C7  2345              || mov T0, T1
  000264C9  A81A              mov     AC1G, AR0  ; XREF OUT: 0x0000001A:MMR_AC1G
  000264CB  2374              || mov T3, T0
  000264CD  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  000264D1  A71A              mov     AC1G, T3  ; XREF OUT: 0x0000001A:MMR_AC1G
  000264D3  2345              || mov T0, T1
  000264D5  42F7              sub     #0Fh, T3
  000264D7  5350              || mov T1, hi(AC0)
  000264D9  A91A              mov     AC1G, AR1  ; XREF OUT: 0x0000001A:MMR_AC1G
  000264DB  5D4D              || sfts AC0, T3, AC1
  000264DD  3C07              mov     #0, T3
  000264DF  5360              || mov T2, hi(AC0)
  000264E1  100930            mant    AC0, AC0
  000264E4  9F90              xccpart AC0 != #0
  000264E6  ED0452            sub     dbl(ST0_55), AC1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000264E9  7B000F97          add     #0Fh, T3, AR1
  000264ED  9ED1              xccpart AC1 >= #0
  000264EF  4405              mov     hi(AC0), T1
  000264F1  9ED1              xccpart AC1 >= #0
  000264F3  C5C3              mov     T1, *AR6+
  000264F5  ED0CBF            mov     dbl(ST0), XAR3  ; XREF OUT: 0x0000000C:dword_C
  000264F8  C963              mov     AR1, *AR3+
  000264FA  431D              || sub #1, AR5
  000264FC  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000264FF  6D1DFF4A          bcc     loc_2644D, AR5 != #0  ; XREF OUT: 0x0002644D:loc_2644D
loc_26503:
  ; XREF IN: 0x000263EF(Code_Near_Jump)
  00026503  4E0E              aadd    #0Eh, SP
  00026505  50F4              popboth XAR7
  00026507  50E4              popboth XAR6
  00026509  50D4              popboth XAR5
  0002650B  3A76              pop     T3, T2
  0002650D  4804              ret
