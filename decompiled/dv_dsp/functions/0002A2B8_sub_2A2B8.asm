; ============================================================================
; Function: sub_2A2B8
; Address:  0x0002A2B8 - 0x0002A36F (size=183 bytes, chunks=1)
; Callers (2):
;   <- 0x0002556E (sub_253D6) [Code_Near_Call]
;   <- 0x0002A3A5 (sub_2A36F) [Code_Near_Call]
; ============================================================================

sub_2A2B8:
  ; XREF IN: 0x0002556E(Code_Near_Call), 0x0002A3A5(Code_Near_Call)
  0002A2B8  3876              psh     T3, T2
  0002A2BA  50E5              pshboth XAR6
  0002A2BC  50F5              pshboth XAR7
  0002A2BE  6D3400A5          bcc     loc_2A367, T0 <= #0  ; XREF OUT: 0x0002A367:loc_2A367
  0002A2C2  7C0001B4          sub     #1, T0, AR3
  0002A2C6  52BE              mov     AR3, BRC0
  0002A2C8  EC41BE            amar    *AR2, XAR3
  0002A2CB  767C2068          mov     #7C20h, T2
  0002A2CF  7678AB78          mov     #78ABh, T3
  0002A2D3  7678AFE8          mov     #78AFh, AR6
  0002A2D7  1406B4            aadd    #6, AR3
  0002A2DA  0E0087            rptb    loc_2A364  ; XREF OUT: 0x0002A364:loc_2A364
  0002A2DD  8E01BD            mov     dbl(*AR0), AC1
  0002A2E0  1E1806            || asub #6, AR3
  0002A2E3  10553D            sfts    AC1, #-3
  0002A2E6  ED6338            mov     dbl(*AR3+), AC3
  0002A2E9  3D44              || mov #4, T0
  0002A2EB  10743D            sub     AC3 >> #3, AC1
  0002A2EE  D3730F            mpymu   *AR3(short(#1)), T3, AC0
  0002A2F1  100531            sfts    AC0, #-15
  0002A2F4  4763              || bset FRCT
  0002A2F6  D4610C            macm    *AR3, T3, AC0
  0002A2F9  4762              || bclr FRCT
  0002A2FB  10053D            sfts    AC0, #-3
  0002A2FE  2410              add     AC1, AC0
  0002A300  23E5              || mov AR6, T1
  0002A302  10C503            sfts    AC0, #3, AC3
  0002A305  54FC              sat     AC3
  0002A307  EB6538            mov     AC3, dbl(*AR3-)
  0002A30A  8005B0            mov     dbl(*AR0+), dbl(*(AR3+T0))
  0002A30D  EC61CE            amar    *AR3, XAR4
  0002A310  47A3              || bset M40
  0002A312  ED6738            mov     dbl(*(AR3+T0)), AC3
  0002A315  ED6938            mov     dbl(*(AR3-T0)), AC3
  0002A318  11343E            || sub AC3 >> #2, AC0
  0002A31B  ED6718            mov     dbl(*(AR3+T0)), AC1
  0002A31E  11333D            || add AC3 >> #3, AC0
  0002A321  8E61BB            mov     AC1, dbl(*AR3)
  0002A324  161806            || asub #6, AR3
  0002A327  806E00            mov     dbl(*(AR3+T0)), dbl(*AR4)
  0002A32A  ED6128            mov     dbl(*AR3), AC2
  0002A32D  47A2              || bclr M40
  0002A32F  D36D1E0001        mpymu   *AR3(#1), T2, AC1
  0002A334  105531            sfts    AC1, #-15
  0002A337  4763              || bset FRCT
  0002A339  D46719            macm    *(AR3+T0), T2, AC1
  0002A33C  4762              || bclr FRCT
  0002A33E  ED6128            mov     dbl(*AR3), AC2
  0002A341  11133E            || add AC1 >> #2, AC0
  0002A344  EC61CE            amar    *AR3, XAR4
  0002A347  D36D1D0001        mpymu   *AR3(#1), T1, AC1
  0002A34C  105531            sfts    AC1, #-15
  0002A34F  4763              || bset FRCT
  0002A351  D46915            macm    *(AR3-T0), T1, AC1
  0002A354  4762              || bclr FRCT
  0002A356  806200            mov     dbl(*AR3), dbl(*AR4)
  0002A359  11143D            || sub AC1 >> #3, AC0
  0002A35C  10C503            sfts    AC0, #3, AC3
  0002A35F  54FC              sat     AC3
  0002A361  EB6138            mov     AC3, dbl(*AR3)
loc_2A364:
  ; XREF IN: 0x0002A2DA(Data_Informational)
  0002A364  EB2338            mov     AC3, dbl(*AR1+)
loc_2A367:
  ; XREF IN: 0x0002A2BE(Code_Near_Jump)
  0002A367  50F4              popboth XAR7
  0002A369  50E4              popboth XAR6
  0002A36B  3A76              pop     T3, T2
  0002A36D  4804              ret
