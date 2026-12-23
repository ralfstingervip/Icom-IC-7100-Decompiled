; ============================================================================
; Function: sub_27F89
; Address:  0x00027F89 - 0x000280CB (size=322 bytes, chunks=1)
; Callers (1):
;   <- 0x0002AF9C (sub_2AF19) [Code_Near_Call]
; Callees (1):
;   -> 0x0002410F (sub_2410F) [Code_Near_Call]
; ============================================================================

sub_27F89:
  ; XREF IN: 0x0002AF9C(Code_Near_Call)
  00027F89  3876              psh     T3, T2
  00027F8B  50D5              pshboth XAR5
  00027F8D  50E5              pshboth XAR6
  00027F8F  50F5              pshboth XAR7
  00027F91  4EF4              aadd    #-0Ch, SP
  00027F93  4617              bset    SMUL
  00027F95  4663              bset    FRCT
  00027F97  3C01              mov     #0, AC1
  00027F99  5340              || mov T0, hi(AC0)
  00027F9B  79010000          mpyk    #100h, AC0
  00027F9F  10053C            sfts    AC0, #-4
  00027FA2  3C03              mov     #0, AC3
  00027FA4  4406              mov     hi(AC0), T2
  00027FA6  4016              add     #1, T2
  00027FA8  3C17              mov     #1, T3
  00027FAA  127460            cmp     T3 < T2, TC1
  00027FAD  4013              add     #1, AC3
  00027FAF  9EE4              xccpart TC1
  00027FB1  4457              sfts    T3, #1
  00027FB3  127460            cmp     T3 < T2, TC1
  00027FB6  4013              add     #1, AC3
  00027FB8  9EE4              xccpart TC1
  00027FBA  4457              sfts    T3, #1
  00027FBC  127460            cmp     T3 < T2, TC1
  00027FBF  4013              add     #1, AC3
  00027FC1  9EE4              xccpart TC1
  00027FC3  4457              sfts    T3, #1
  00027FC5  127460            cmp     T3 < T2, TC1
  00027FC8  4013              add     #1, AC3
  00027FCA  9EE4              xccpart TC1
  00027FCC  4457              sfts    T3, #1
  00027FCE  127460            cmp     T3 < T2, TC1
  00027FD1  4013              add     #1, AC3
  00027FD3  9EE4              xccpart TC1
  00027FD5  243A              add     AC3, AR2
  00027FD7  3433              neg     AC3
  00027FD9  22B7              mov     AR3, T3
  00027FDB  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00027FDE  11053F            || sfts AC0, #-1
  00027FE1  7E800011          or      #8000h, AC1, AC1
  00027FE5  23AD              || mov AR2, AR5
  00027FE7  ED120898          mov     dbl(mmap(@AC0H)), AC0  ; XREF OUT: 0x00000012:MMR_AC0H
  00027FEB  EB0495            mov     XAR1, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027FEE  2510              || add AC1, AC0
  00027FF0  C014              mov     AC0, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  00027FF2  450E              || mov hi(AC0), AR6
  00027FF4  6D3500C3          bcc     loc_280BB, T1 <= #0  ; XREF OUT: 0x000280BB:loc_280BB
  00027FF8  EB0885            mov     XAR0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00027FFB  2356              || mov T1, T2
  00027FFD  908C              mov     XAR0, XAR4
loc_27FFF:
  ; XREF IN: 0x000280B7(Code_Near_Jump)
  00027FFF  A914              mov     AC0G, AR1  ; XREF OUT: 0x00000014:MMR_AC0G
  00028001  ED0018            mov     dbl(IER0), AC1  ; XREF OUT: 0x00000000:MMR_IER0
  00028004  53E2              || mov AR6, hi(AC2)
  00028006  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00028009  2B92              || or AR1, AC2
  0002800B  2412              add     AC1, AC2
  0002800D  23EF              || mov AR6, AR7
  0002800F  EB1028            mov     AC2, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00028012  23F0              || mov AR7, AC0
  00028014  5000              sftl    AC0, #1
  00028016  4762              || bclr FRCT
  00028018  76007F98          mov     #7Fh, AR1
  0002801C  250B              || add AC0, AR3
  0002801E  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00028021  4716              || bclr SMUL
  00028023  442E              mov     hi(AC2), AR6
  00028025  A014              mov     AC0G, AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  00028027  319E              || min AR1, AR6
  00028029  76FFFE40          bfxtr   #0FFFEh, AC0, T0
  0002802D  D36D0C0001        mpymu   *AR3(#1), T0, AC0
  00028032  100531            sfts    AC0, #-15
  00028035  4763              || bset FRCT
  00028037  D46100            macm    *AR3, T0, AC0
  0002803A  4762              || bclr FRCT
  0002803C  ED6124            sub     AC0, dbl(*AR3), AC2
  0002803F  2234              mov     AC3, T0
  00028041  5CA1              sfts    AC2, T0
  00028043  A912              mov     AC0H, AR1  ; XREF OUT: 0x00000012:MMR_AC0H
  00028045  23E0              || mov AR6, AC0
  00028047  2294              mov     AR1, T0
  00028049  C914              mov     AR1, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  0002804B  5141              || sftl T0, #-1
  0002804D  ED049F            mov     dbl(ST0_55), XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00028050  5100              || sftl AC0, #1
  00028052  2409              add     AC0, AR1
  00028054  D32D0C0001        mpymu   *AR1(#1), T0, AC0
  00028059  100531            sfts    AC0, #-15
  0002805C  4763              || bset FRCT
  0002805E  D42100            macm    *AR1, T0, AC0
  00028061  4762              || bclr FRCT
  00028063  46A3              bset    M40
  00028065  2234              mov     AC3, T0
  00028067  5C01              sfts    AC0, T0
  00028069  2402              add     AC0, AC2
  0002806B  23E9              || mov AR6, AR1
  0002806D  26F9              sub     AR7, AR1
  0002806F  3D2A              || mov #2, AR2
  00028071  1294A0            cmp     AR1 < AR2, TC1
  00028074  66E4              bcc     loc_28085, TC1  ; XREF OUT: 0x00028085:loc_28085
  00028076  4329              || sub #2, AR1
  00028078  529E              mov     AR1, BRC0
  0002807A  402B              add     #2, AR3
  0002807C  4A85              rptblocal loc_28083  ; XREF OUT: 0x00028083:loc_28083
  0002807E  ED6318            mov     dbl(*AR3+), AC1
  00028081  5C51              sfts    AC1, T0
loc_28083:
  ; XREF IN: 0x0002807C(Data_Informational)
  00028083  2412              add     AC1, AC2
loc_28085:
  ; XREF IN: 0x00028074(Code_Near_Jump)
  00028085  22DF              mov     AR5, AR7
  00028087  102900            mant    AC2, AC0
  0002808A  76FFC598          mov     #-3Bh, AR1
  0002808E  254F              || add T0, AR7
  00028090  12F490            cmp     AR7 < AR1, TC1
  00028093  46A2              bclr    M40
  00028095  FB818800          mov     #-7800h, *AR4
  00028099  046413            bcc     loc_280B1, TC1  ; XREF OUT: 0x000280B1:loc_280B1
  0002809C  4504              || mov hi(AC0), T0
  0002809E  040410            bcc     loc_280B1, T0 == #0  ; XREF OUT: 0x000280B1:loc_280B1
  000280A1  7B001E5F          add     #1Eh, AR7, T1
  000280A5  6C02410F          call    sub_2410F  ; XREF OUT: 0x0002410F:sub_2410F
  000280A9  3D58              || mov #5, AR0
  000280AB  2279              mov     T3, AR1
  000280AD  2449              add     T0, AR1
  000280AF  C981              mov     AR1, *AR4
loc_280B1:
  ; XREF IN: 0x00028099(Code_Near_Jump), 0x0002809E(Code_Near_Jump)
  000280B1  4216              sub     #1, T2
  000280B3  B483              amar    *AR4+
  000280B5  4119              || add #1, AR1
  000280B7  6D16FF44          bcc     loc_27FFF, T2 != #0  ; XREF OUT: 0x00027FFF:loc_27FFF
loc_280BB:
  ; XREF IN: 0x00027FF4(Code_Near_Jump)
  000280BB  4616              bclr    SMUL
  000280BD  4662              bclr    FRCT
  000280BF  4E0C              aadd    #0Ch, SP
  000280C1  50F4              popboth XAR7
  000280C3  50E4              popboth XAR6
  000280C5  50D4              popboth XAR5
  000280C7  3A76              pop     T3, T2
  000280C9  4804              ret
