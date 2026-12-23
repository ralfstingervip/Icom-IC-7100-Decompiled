; ============================================================================
; Function: sub_20B31
; Address:  0x00020B31 - 0x00020D15 (size=484 bytes, chunks=1)
; Callers (1):
;   <- 0x00023C3A (sub_23BA2) [Code_Near_Call]
; Callees (7):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
;   -> 0x00020000 (sub_20000) [Code_Near_Call]
;   -> 0x000244D7 (sub_244D7) [Code_Near_Call]
;   -> 0x00020500 (sub_20500) [Code_Near_Call]
;   -> 0x00020981 (sub_20981) [Code_Near_Call]
;   -> 0x00020A10 (sub_20A10) [Code_Near_Call]
;   -> 0x000241D2 (sub_241D2) [Code_Near_Call]
; ============================================================================

sub_20B31:
  ; XREF IN: 0x00023C3A(Code_Near_Call)
  00020B31  3876              psh     T3, T2
  00020B33  50D5              pshboth XAR5
  00020B35  2247              mov     T0, T3
  00020B37  170049            || mov #4, BRC0
  00020B3A  EC01DE            amar    *AR0, XAR5
  00020B3D  51E5              || pshboth XAR6
  00020B3F  ECA1BE            amar    *AR5, XAR3
  00020B42  51F5              || pshboth XAR7
  00020B44  4EE4              aadd    #-1Ch, SP
  00020B46  8C2EB5147F        mov     T1, AR7  ; XREF OUT: 0x0000002E:MMR_AR7
  00020B4B  EB3095            mov     XAR1, dbl(SP)  ; XREF OUT: 0x00000030:word_30
  00020B4E  4B84              || rptblocal loc_20B54  ; XREF OUT: 0x00020B54:loc_20B54
  00020B50  A961              mov     *AR3, AR1
  00020B52  C973              mov     AR1, *(AR3+T1)
loc_20B54:
  ; XREF IN: 0x00020B4E(Data_Informational)
  00020B54  B465              amar    *AR3-
  00020B56  ECA1BE            amar    *AR5, XAR3
  00020B59  ECA1EE            amar    *AR5, XAR6
  00020B5C  ECA1FE            amar    *AR5, XAR7
  00020B5F  B46F0091          amar    *+AR3(#91h)
  00020B63  B4CF0089          amar    *+AR6(#89h)
  00020B67  B4EF009A          amar    *+AR7(#9Ah)
  00020B6B  EB34B5            mov     XAR3, dbl(BRC0)  ; XREF OUT: 0x00000034:MMR_BRC0
  00020B6E  3D26              || mov #2, T2
loc_20B70:
  ; XREF IN: 0x00020B90(Code_Near_Jump)
  00020B70  ED348F            mov     dbl(BRC0), XAR0  ; XREF OUT: 0x00000034:MMR_BRC0
  00020B73  ECC19E            amar    *AR6, XAR1
  00020B76  3D84              || mov #8, T0
  00020B78  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00020B7C  ED34BF            mov     dbl(BRC0), XAR3  ; XREF OUT: 0x00000034:MMR_BRC0
  00020B7F  A9E1              mov     *AR7, AR1
  00020B81  8CF3              mov     AR1, *(AR7+T1)
  00020B83  E91608            || asub #8, AR6
  00020B86  B4E5              amar    *AR7-
  00020B88  4316              || sub #1, T2
  00020B8A  8E34BB16B508      mov     XAR3, dbl(BRC0)  ; XREF OUT: 0x00000034:MMR_BRC0
  00020B90  0416DD            bcc     loc_20B70, T2 != #0  ; XREF OUT: 0x00020B70:loc_20B70
  00020B93  ED308F            mov     dbl(SP), XAR0  ; XREF OUT: 0x00000030:word_30
  00020B96  A52E              mov     AR7, T1  ; XREF OUT: 0x0000002E:MMR_AR7
  00020B98  2374              || mov T3, T0
  00020B9A  08F463            call    sub_20000  ; XREF OUT: 0x00020000:sub_20000
  00020B9D  76EC00A8          mov     #-1400h, AR2
  00020BA1  A9AD0024          mov     *AR5(#24h), AR1
  00020BA5  1294A0            cmp     AR1 < AR2, TC1
  00020BA8  C4AD0025          mov     T0, *AR5(#25h)
  00020BAC  7A459A0A          mov     #459Ah << #16, AC0
  00020BB0  9EF4              xccpart !TC1
  00020BB2  047432            bcc     loc_20BE7, !TC1  ; XREF OUT: 0x00020BE7:loc_20BE7
  00020BB5  B1AD0024          mov     *AR5(#24h) << #16, AC1
  00020BB9  7A14000A          mov     #1400h << #16, AC0
  00020BBD  2410              add     AC1, AC0
  00020BBF  100500            sfts    AC0, #0
  00020BC2  79550A00          mpyk    #550Ah, AC0
  00020BC6  76FCAE98          mov     #-352h, AR1
  00020BCA  4504              || mov hi(AC0), T0
  00020BCC  2E94              max     AR1, T0
  00020BCE  5240              mov     T0, hi(AC0)
  00020BD0  3D75              || mov #7, T1
  00020BD2  4404              mov     hi(AC0), T0
  00020BD4  3D08              || mov #0, AR0
  00020BD6  6C0244D7          call    sub_244D7  ; XREF OUT: 0x000244D7:sub_244D7
  00020BDA  7A8B340A          mov     #-74CCh << #16, AC0
  00020BDE  100700            sftl    AC0, #0
  00020BE1  A9AD0024          mov     *AR5(#24h), AR1
  00020BE5  5800              mpy     T0, AC0
loc_20BE7:
  ; XREF IN: 0x00020BB2(Code_Near_Jump)
  00020BE7  ECA1BE            amar    *AR5, XAR3
  00020BEA  8E00BB14B549      mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00020BF0  ECA1BE            amar    *AR5, XAR3
  00020BF3  8E04BB14B559      mov     XAR3, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020BF9  ECA1BE            amar    *AR5, XAR3
  00020BFC  8E08BB14B569      mov     XAR3, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00020C02  ECA1BE            amar    *AR5, XAR3
  00020C05  B46F0081          amar    *+AR3(#81h)
  00020C09  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00020C0C  ECA1BE            amar    *AR5, XAR3
  00020C0F  B46F0099          amar    *+AR3(#99h)
  00020C13  EB10B5            mov     XAR3, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00020C16  ECA1BE            amar    *AR5, XAR3
  00020C19  8E14BB14B57A      mov     XAR3, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  00020C1F  EC28BE            amar    AR4, XAR3  ; XREF OUT: 0x00000028:MMR_AR4
  00020C22  EB18B5            mov     XAR3, dbl(AC1H)  ; XREF OUT: 0x00000018:MMR_AC1H
  00020C25  AAAD009C          mov     *AR5(#9Ch), AR2
  00020C29  ECA1BE            amar    *AR5, XAR3
  00020C2C  CA1C              mov     AR2, T3  ; XREF OUT: 0x0000001C:word_1C
  00020C2E  B46F009D          amar    *+AR3(#9Dh)
  00020C32  BC1E              mov     hi(AC0), TRN0  ; XREF OUT: 0x0000001E:MMR_TRN0
  00020C34  EB20B5            mov     XAR3, dbl(AR0)  ; XREF OUT: 0x00000020:MMR_AR0
  00020C37  ECA1CE            amar    *AR5, XAR4
  00020C3A  8C24C91439        mov     AR1, AR2  ; XREF OUT: 0x00000024:MMR_AR2
  00020C3F  ECA1AE            amar    *AR5, XAR2
  00020C42  ECA1BE            amar    *AR5, XAR3
  00020C45  ED308F            mov     dbl(SP), XAR0  ; XREF OUT: 0x00000030:word_30
  00020C48  1479A4            aadd    #79h, AR2
  00020C4B  8A2E              mov     AR7, T1  ; XREF OUT: 0x0000002E:MMR_AR7
  00020C4D  B51C29            || aadd #29h, AR3
  00020C50  ECA19E            amar    *AR5, XAR1
  00020C53  2374              || mov T3, T0
  00020C55  08F8A8            call    sub_20500  ; XREF OUT: 0x00020500:sub_20500
  00020C58  C42A              mov     T0, AR5  ; XREF OUT: 0x0000002A:MMR_AR5
  00020C5A  A8AD0024          mov     *AR5(#24h), AR0
  00020C5E  A4AD0025          mov     *AR5(#25h), T0
  00020C62  A52A              mov     AR5, T1  ; XREF OUT: 0x0000002A:MMR_AR5
  00020C64  08FD1A            call    sub_20981  ; XREF OUT: 0x00020981:sub_20981
  00020C67  A928              mov     AR4, AR1  ; XREF OUT: 0x00000028:MMR_AR4
  00020C69  AA2A              mov     AR5, AR2  ; XREF OUT: 0x0000002A:MMR_AR5
  00020C6B  12A890            cmp     AR2 >= AR1, TC1
  00020C6E  C4AD0024          mov     T0, *AR5(#24h)
  00020C72  C92A              mov     AR1, AR5  ; XREF OUT: 0x0000002A:MMR_AR5
  00020C74  9EF4              xccpart !TC1
  00020C76  A5AD0025          mov     *AR5(#25h), T1
  00020C7A  ABAD0022          mov     *AR5(#22h), AR3
  00020C7E  ACAD009C          mov     *AR5(#9Ch), AR4
  00020C82  EC2A8E            amar    AR5, XAR0  ; XREF OUT: 0x0000002A:MMR_AR5
  00020C85  A4AD0026          mov     *AR5(#26h), T0
  00020C89  AAAD0028          mov     *AR5(#28h), AR2
  00020C8D  A9AD0024          mov     *AR5(#24h), AR1
  00020C91  08FD7C            call    sub_20A10  ; XREF OUT: 0x00020A10:sub_20A10
  00020C94  A92A              mov     AR5, AR1  ; XREF OUT: 0x0000002A:MMR_AR5
  00020C96  234F              || mov T0, AR7
  00020C98  C9AD007B          mov     AR1, *AR5(#7Bh)
  00020C9C  041F47            bcc     loc_20CE6, AR7 != #0  ; XREF OUT: 0x00020CE6:loc_20CE6
  00020C9F  7AE6660A          mov     #-199Ah << #16, AC0
  00020CA3  100700            sftl    AC0, #0
  00020CA6  D3AD100028        mpym    *AR5(#28h), AC0, AC1
  00020CAB  1A0001            or      #0, AC1, AC0
  00020CAE  100830            exp     AC0, T3
  00020CB1  7ACCCC0A          mov     #-3334h << #16, AC0
  00020CB5  100700            sftl    AC0, #0
  00020CB8  D3AD000025        mpym    *AR5(#25h), AC0
  00020CBD  1A0020            or      #0, AC0, AC2
  00020CC0  102820            exp     AC2, T2
  00020CC3  3D45              || mov #4, T1
  00020CC5  2665              sub     T2, T1
  00020CC7  5D5D              || sfts AC1, T3
  00020CC9  4418              mov     hi(AC1), AR0
  00020CCB  3D79              || mov #7, AR1
  00020CCD  2679              sub     T3, AR1
  00020CCF  5D09              || sfts AC0, T2
  00020CD1  EC2CAE            amar    AR6, XAR2  ; XREF OUT: 0x0000002C:MMR_AR6
  00020CD4  4504              || mov hi(AC0), T0
  00020CD6  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00020CDA  A52C              mov     AR6, T1  ; XREF OUT: 0x0000002C:MMR_AR6
  00020CDC  4275              sub     #7, T1
  00020CDE  5240              mov     T0, hi(AC0)
  00020CE0  5C05              sfts    AC0, T1
  00020CE2  BCAD0028          mov     hi(AC0), *AR5(#28h)
loc_20CE6:
  ; XREF IN: 0x00020C9C(Code_Near_Jump)
  00020CE6  3C8A              mov     #8, AR2
  00020CE8  A9AD009C          mov     *AR5(#9Ch), AR1
  00020CEC  1298A0            cmp     AR1 >= AR2, TC1
  00020CEF  4019              add     #1, AR1
  00020CF1  9EF4              xccpart !TC1
  00020CF3  96F4              xccpart !TC1
  00020CF5  C9AD009C          mov     AR1, *AR5(#9Ch)
  00020CF9  A9AD0022          mov     *AR5(#22h), AR1
  00020CFD  5090              sftl    AR1, #1
  00020CFF  2AF9              or      AR7, AR1
  00020D01  C9AD0022          mov     AR1, *AR5(#22h)
  00020D05  A4AD0022          mov     *AR5(#22h), T0
  00020D09  4E1C              aadd    #1Ch, SP
  00020D0B  50F4              popboth XAR7
  00020D0D  50E4              popboth XAR6
  00020D0F  50D4              popboth XAR5
  00020D11  3A76              pop     T3, T2
  00020D13  4804              ret
