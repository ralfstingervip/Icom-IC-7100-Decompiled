; ============================================================================
; Function: sub_231C1
; Address:  0x000231C1 - 0x000233A0 (size=479 bytes, chunks=1)
; Callers (3):
;   <- 0x0002378E (sub_23560) [Code_Near_Call]
;   <- 0x0002382B (sub_23560) [Code_Near_Call]
;   <- 0x00026639 (sub_265EF) [Code_Near_Call]
; Callees (6):
;   -> 0x00024134 (sub_24134) [Code_Near_Call]
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
;   -> 0x000241D2 (sub_241D2) [Code_Near_Call]
;   -> 0x00024126 (sub_24126) [Code_Near_Call]
;   -> 0x00023159 (sub_23159) [Code_Near_Call]
;   -> 0x00026577 (sub_26577) [Code_Near_Call]
; ============================================================================

sub_231C1:
  ; XREF IN: 0x0002378E(Code_Near_Call), 0x0002382B(Code_Near_Call), 0x00026639(Code_Near_Call)
  000231C1  3876              psh     T3, T2
  000231C3  50D5              pshboth XAR5
  000231C5  50E5              pshboth XAR6
  000231C7  239D              || mov AR1, AR5
  000231C9  50F5              pshboth XAR7
  000231CB  2349              || mov T0, AR1
  000231CD  4EF2              aadd    #-0Eh, SP
  000231CF  C412              mov     T0, AC0H  ; XREF OUT: 0x00000012:MMR_AC0H
  000231D1  5390              || mov AR1, hi(AC0)
  000231D3  EB1408            mov     AC0, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  000231D6  CB08              mov     AR3, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  000231D8  EB0CA5            mov     XAR2, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000231DB  C510              mov     T1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  000231DD  EC01FE            amar    *AR0, XAR7
  000231E0  ED1408            mov     dbl(AC0G), AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  000231E3  2354              || mov T1, T0
  000231E5  6C024134          call    sub_24134  ; XREF OUT: 0x00024134:sub_24134
  000231E9  A910              mov     AC0L, AR1  ; XREF OUT: 0x00000010:MMR_AC0L
  000231EB  7C000F59          sub     #0Fh, AR1, T1
  000231EF  ED1408            mov     dbl(AC0G), AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  000231F2  450E              || mov hi(AC0), AR6
  000231F4  5C45              sfts    AC0, T1, AC1
  000231F6  52E0              mov     AR6, hi(AC0)
  000231F8  2610              sub     AC1, AC0
  000231FA  10050F            sfts    AC0, #15
  000231FD  52D0              mov     AR5, hi(AC0)
  000231FF  4506              || mov hi(AC0), T2
  00023201  1A0010            or      #0, AC0, AC1
  00023204  101830            exp     AC1, T3
  00023207  3F48              || mov #-4, AR0
  00023209  EC069E            amar    ST1_55, XAR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002320C  3D14              || mov #1, T0
  0002320E  2678              sub     T3, AR0
  00023210  5D0D              || sfts AC0, T3
  00023212  7A40000A          mov     #4000h << #16, AC0
  00023216  4505              || mov hi(AC0), T1
  00023218  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  0002321C  A510              mov     AC0L, T1  ; XREF OUT: 0x00000010:MMR_AC0L
  0002321E  A906              mov     ST1_55, AR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00023220  A412              mov     AC0H, T0  ; XREF OUT: 0x00000012:MMR_AC0H
  00023222  2348              || mov T0, AR0
  00023224  EC04AE            amar    ST0_55, XAR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023227  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  0002322B  5240              mov     T0, hi(AC0)
  0002322D  EB1408            mov     AC0, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  00023230  A404              mov     ST0_55, T0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023232  ED1408            mov     dbl(AC0G), AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  00023235  6C024126          call    sub_24126  ; XREF OUT: 0x00024126:sub_24126
  00023239  20                nop
  0002323A  4409              mov     hi(AC0), AR1
  0002323C  4409              mov     hi(AC0), AR1
  0002323E  5392              || mov AR1, hi(AC2)
  00023240  A504              mov     ST0_55, T1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023242  7600A698          mov     #0A6h, AR1
  00023246  2390              || mov AR1, AC0
  00023248  42F5              sub     #0Fh, T1
  0002324A  ED1418            mov     dbl(AC0G), AC1  ; XREF OUT: 0x00000014:MMR_AC0G
  0002324D  3190              || min AR1, AC0
  0002324F  760096B8          mov     #96h, AR3
  00023253  5D55              || sfts AC1, T1
  00023255  2621              sub     AC2, AC1
  00023257  2309              || mov AC0, AR1
  00023259  12B490            cmp     AR3 < AR1, TC1
  0002325C  11550F            || sfts AC1, #15
  0002325F  C010              mov     AC0, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  00023261  451A              || mov hi(AC1), AR2
  00023263  65E4              bcc     loc_23270, TC1  ; XREF OUT: 0x00023270:loc_23270
  00023265  7B001099          add     #10h, AR1
  00023269  C912              mov     AR1, AC0H  ; XREF OUT: 0x00000012:MMR_AC0H
  0002326B  64C9              bcc     loc_23276, AR1 > #0  ; XREF OUT: 0x00023276:loc_23276
  0002326D  060122            b       loc_23392  ; XREF OUT: 0x00023392:loc_23392
loc_23270:
  ; XREF IN: 0x00023263(Code_Near_Jump)
  00023270  7600A698          mov     #0A6h, AR1
  00023274  C912              mov     AR1, AC0H  ; XREF OUT: 0x00000012:MMR_AC0H
loc_23276:
  ; XREF IN: 0x0002326B(Code_Near_Jump)
  00023276  5260              mov     T2, hi(AC0)
  00023278  EC31BE0F0000      amar    *(#0F0000h), XAR3  ; XREF OUT: 0x001E0000
  0002327E  104531            sfts    AC0, #-15, AC1
  00023281  52A0              mov     AR2, hi(AC0)
  00023283  108531            sfts    AC0, #-15, AC2
  00023286  90B0              mov     XAR3, AC0
  00023288  2420              add     AC2, AC0
  0002328A  EB1408            mov     AC0, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  0002328D  23D0              || mov AR5, AC0
  0002328F  100509            sfts    AC0, #9
  00023292  100507            sfts    AC0, #7
  00023295  BC18              mov     hi(AC0), AC1H  ; XREF OUT: 0x00000018:MMR_AC1H
  00023297  A518              mov     AC1H, T1  ; XREF OUT: 0x00000018:MMR_AC1H
  00023299  5250              mov     T1, hi(AC0)
  0002329B  4763              || bset FRCT
  0002329D  5808              mpy     T2, AC0
  0002329F  23E7              || mov AR6, T3
  000232A1  100535            sfts    AC0, #-11
  000232A4  04573F            bcc     loc_232E6, T3 >= #0  ; XREF OUT: 0x000232E6:loc_232E6
  000232A7  3479              neg     T3, AR1
  000232A9  5292              mov     AR1, hi(AC2)
  000232AB  76FFF098          mov     #-10h, AR1
  000232AF  59A4              || mpy T1, AC2
  000232B1  10A504            sfts    AC2, #4
  000232B4  2420              add     AC2, AC0
  000232B6  137490            || cmp T3 < AR1, TC1
  000232B9  5272              mov     T3, hi(AC2)
  000232BB  9EF4              xccpart !TC1
  000232BD  2621              sub     AC2, AC1
  000232BF  9EF4              xccpart !TC1
  000232C1  6574              bcc     loc_232CD, !TC1  ; XREF OUT: 0x000232CD:loc_232CD
  000232C3  EC31BE100000      amar    *(#100000h), XAR3  ; XREF OUT: 0x00200000
  000232C9  90B2              mov     XAR3, AC2
  000232CB  2421              add     AC2, AC1
loc_232CD:
  ; XREF IN: 0x000232C1(Code_Near_Jump)
  000232CD  A910              mov     AC0L, AR1  ; XREF OUT: 0x00000010:MMR_AC0L
  000232CF  045912            bcc     loc_232E4, AR1 >= #0  ; XREF OUT: 0x000232E4:loc_232E4
  000232D2  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  000232D8  5293              mov     AR1, hi(AC3)
  000232DA  90B2              mov     XAR3, AC2
  000232DC  ED14F0            add     dbl(AC0G), AC3  ; XREF OUT: 0x00000014:MMR_AC0G
  000232DF  2432              add     AC3, AC2
  000232E1  EB1428            mov     AC2, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
loc_232E4:
  ; XREF IN: 0x000232CF(Code_Near_Jump)
  000232E4  3C07              mov     #0, T3
loc_232E6:
  ; XREF IN: 0x000232A4(Code_Near_Jump)
  000232E6  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  000232E8  7C001049          sub     #10h, AR1, T0
  000232EC  2373              || mov T3, AC3
  000232EE  90F2              mov     XAR7, AC2
  000232F0  23E9              || mov AR6, AR1
  000232F2  2679              sub     T3, AR1
  000232F4  5130              || sftl AC3, #1
  000232F6  2246              mov     T0, T2
  000232F8  2532              || add AC3, AC2
  000232FA  7B0010D9          add     #10h, AR1, AR5
  000232FE  902F              mov     AC2, XAR7
  00023300  043D1F            bcc     loc_23322, AR5 <= #0  ; XREF OUT: 0x00023322:loc_23322
  00023303  ED0C9F            mov     dbl(ST0), XAR1  ; XREF OUT: 0x0000000C:dword_C
  00023306  4662              bclr    FRCT
  00023308  7B00107E          add     #10h, AR6, T3
  0002330C  AA18              mov     AC1H, AR2  ; XREF OUT: 0x00000018:MMR_AC1H
  0002330E  3D1B              || mov #1, AR3
  00023310  ECE18E            amar    *AR7, XAR0
  00023313  23D5              || mov AR5, T1
  00023315  08FE41            call    sub_23159  ; XREF OUT: 0x00023159:sub_23159
  00023318  22D1              mov     AR5, AC1
  0002331A  90F2              mov     XAR7, AC2
  0002331C  5010              sftl    AC1, #1
  0002331E  2421              add     AC2, AC1
  00023320  901F              mov     AC1, XAR7
loc_23322:
  ; XREF IN: 0x00023300(Code_Near_Jump)
  00023322  A910              mov     AC0L, AR1  ; XREF OUT: 0x00000010:MMR_AC0L
  00023324  2679              sub     T3, AR1
  00023326  4019              add     #1, AR1
  00023328  C908              mov     AR1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002332A  043946            bcc     loc_23373, AR1 <= #0  ; XREF OUT: 0x00023373:loc_23373
  0002332D  A910              mov     AC0L, AR1  ; XREF OUT: 0x00000010:MMR_AC0L
  0002332F  AE08              mov     ST3_55, AR6  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023331  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00023334  7B000179          add     #1, AR1, T3
  00023338  ECE1DE            amar    *AR7, XAR5
  0002333B  A918              mov     AC1H, AR1  ; XREF OUT: 0x00000018:MMR_AC1H
  0002333D  C910              mov     AR1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
loc_2333F:
  ; XREF IN: 0x0002335F(Code_Near_Jump)
  0002333F  ED0C9F            mov     dbl(ST0), XAR1  ; XREF OUT: 0x0000000C:dword_C
  00023342  A410              mov     AC0L, T0  ; XREF OUT: 0x00000010:MMR_AC0L
  00023344  4762              || bclr FRCT
  00023346  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00023349  4792              || bclr SATD
  0002334B  6C026577          call    sub_26577  ; XREF OUT: 0x00026577:sub_26577
  0002334F  20                nop
  00023350  5C09              sfts    AC0, T2
  00023352  100500            sfts    AC0, #0
  00023355  4793              || bset SATD
  00023357  EDA100            add     dbl(*AR5), AC0
  0002335A  431E              || sub #1, AR6
  0002335C  EBA308            mov     AC0, dbl(*AR5+)
  0002335F  041EDD            bcc     loc_2333F, AR6 != #0  ; XREF OUT: 0x0002333F:loc_2333F
  00023362  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023364  90F2              mov     XAR7, AC2
  00023366  2291              mov     AR1, AC1
  00023368  5010              sftl    AC1, #1
  0002336A  4792              || bclr SATD
  0002336C  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0002336F  2521              || add AC2, AC1
  00023371  901F              mov     AC1, XAR7
loc_23373:
  ; XREF IN: 0x0002332A(Code_Near_Jump)
  00023373  A912              mov     AC0H, AR1  ; XREF OUT: 0x00000012:MMR_AC0H
  00023375  2679              sub     T3, AR1
  00023377  7B000159          add     #1, AR1, T1
  0002337B  043514            bcc     loc_23392, T1 <= #0  ; XREF OUT: 0x00023392:loc_23392
  0002337E  ED0C9F            mov     dbl(ST0), XAR1  ; XREF OUT: 0x0000000C:dword_C
  00023381  AA18              mov     AC1H, AR2  ; XREF OUT: 0x00000018:MMR_AC1H
  00023383  4762              || bclr FRCT
  00023385  ED1418            mov     dbl(AC0G), AC1  ; XREF OUT: 0x00000014:MMR_AC0G
  00023388  3F1B              || mov #-1, AR3
  0002338A  ECE18E            amar    *AR7, XAR0
  0002338D  2364              || mov T2, T0
  0002338F  08FDC7            call    sub_23159  ; XREF OUT: 0x00023159:sub_23159
loc_23392:
  ; XREF IN: 0x0002326D(Code_Near_Jump), 0x0002337B(Code_Near_Jump)
  00023392  4E0E              aadd    #0Eh, SP
  00023394  50F4              popboth XAR7
  00023396  50E4              popboth XAR6
  00023398  50D4              popboth XAR5
  0002339A  3A76              pop     T3, T2
  0002339C  4662              bclr    FRCT
  0002339E  4804              ret
