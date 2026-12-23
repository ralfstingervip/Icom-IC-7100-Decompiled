; ============================================================================
; Function: sub_28A00
; Address:  0x00028A00 - 0x00028B1C (size=284 bytes, chunks=1)
; Callers (1):
;   <- 0x00029FE8 (sub_29EAB) [Code_Near_Call]
; Callees (3):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x0002A937 (sub_2A937) [Code_Near_Call]
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_28A00:
  ; XREF IN: 0x00029FE8(Code_Near_Call)
  00028A00  3876              psh     T3, T2
  00028A02  50D5              pshboth XAR5
  00028A04  3C00              mov     #0, AC0
  00028A06  2357              || mov T1, T3
  00028A08  76003858          mov     #38h, T1
  00028A0C  51E5              || pshboth XAR6
  00028A0E  EC01DE            amar    *AR0, XAR5
  00028A11  51F5              || pshboth XAR7
  00028A13  4EFE              aadd    #-2, SP
  00028A15  E6A103            mov     #3, *AR5
  00028A18  8EB98B140808      mov     AC0, dbl(*AR5(short(#4)))
  00028A1E  76B00148          mov     #-4FFFh, T0
  00028A22  234F              || mov T0, AR7
  00028A24  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00028A28  2274              mov     T3, T0
  00028A2A  6C02A937          call    sub_2A937  ; XREF OUT: 0x0002A937:sub_2A937
  00028A2E  040464            bcc     loc_28A95, T0 == #0  ; XREF OUT: 0x00028A95:loc_28A95
  00028A31  3C2A              mov     #2, AR2
  00028A33  7C000194          sub     #1, T0, AR1
  00028A37  12A894            cmpu    AR2 >= AR1, TC1
  00028A3A  6764              bcc     loc_28A4A, TC1  ; XREF OUT: 0x00028A4A:loc_28A4A
  00028A3C  3C49              mov     #4, AR1
  00028A3E  124090            cmp     T0 == AR1, TC1
  00028A41  6D7400B0          bcc     loc_28AF5, !TC1  ; XREF OUT: 0x00028AF5:loc_28AF5
  00028A45  0600C6            b       loc_28B10  ; XREF OUT: 0x00028B10:loc_28B10
  00028A48  3D04              || mov #0, T0
loc_28A4A:
  ; XREF IN: 0x00028A3A(Code_Near_Jump)
  00028A4A  7C008047          sub     #80h, T3, T0
  00028A4E  7A00000A          mov     #0 << #16, AC0
  00028A52  2371              || mov T3, AC1
  00028A54  EC31BE00C943      amar    *(#word_19286), XAR3  ; XREF OUT: 0x00019286:word_19286
  00028A5A  7EC96700          or      #0C967h, AC0, AC0
  00028A5E  5010              sftl    AC1, #1
  00028A60  A96B              mov     *AR3(T0), AR1
  00028A62  2510              || add AC1, AC0
  00028A64  900B              mov     AC0, XAR3
  00028A66  EC61AE            amar    *AR3, XAR2
  00028A69  B44FFF00          amar    *+AR2(#-100h)
  00028A6D  90D1              mov     XAR5, AC1
  00028A6F  A241              mov     *AR2, AC2
  00028A71  2421              add     AC2, AC1
  00028A73  901C              mov     AC1, XAR4
  00028A75  B46FFF01          amar    *+AR3(#-0FFh)
  00028A79  C9BD              mov     AR1, *AR5(short(#6))
  00028A7B  90D0              mov     XAR5, AC0
  00028A7D  A161              mov     *AR3, AC1
  00028A7F  CF9F              mov     AR7, *AR4(short(#7))
  00028A81  2510              || add AC1, AC0
  00028A83  900C              mov     AC0, XAR4
  00028A85  A961              mov     *AR3, AR1
  00028A87  F9410808          mov     *AR2 << #8, AC0
  00028A8B  2A90              or      AR1, AC0
  00028A8D  CF9F              mov     AR7, *AR4(short(#7))
  00028A8F  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00028A92  06005B            b       loc_28AF0  ; XREF OUT: 0x00028AF0:loc_28AF0
loc_28A95:
  ; XREF IN: 0x00028A2E(Code_Near_Jump)
  00028A95  2270              mov     T3, AC0
  00028A97  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  00028A9D  10053C            sfts    AC0, #-4
  00028AA0  220E              mov     AC0, AR6
  00028AA2  90B1              mov     XAR3, AC1
  00028AA4  52E0              mov     AR6, hi(AC0)
  00028AA6  2401              add     AC0, AC1
  00028AA8  101500            sfts    AC1, #0, AC0
  00028AAB  100820            exp     AC0, T2
  00028AAE  76001788          mov     #17h, AR0
  00028AB2  5370              || mov T3, hi(AC0)
  00028AB4  1A0020            or      #0, AC0, AC2
  00028AB7  102810            exp     AC2, T1
  00028ABA  3DF4              || mov #0Fh, T0
  00028ABC  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00028ABF  2754              || sub T1, T0
  00028AC1  2668              sub     T2, AR0
  00028AC3  5D59              || sfts AC1, T2
  00028AC5  4415              mov     hi(AC1), T1
  00028AC7  5D05              || sfts AC0, T1
  00028AC9  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00028ACD  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  00028ACF  4045              add     #4, T1
  00028AD1  5240              mov     T0, hi(AC0)
  00028AD3  5C05              sfts    AC0, T1
  00028AD5  BCBD              mov     hi(AC0), *AR5(short(#6))
  00028AD7  ECA1BE            amar    *AR5, XAR3
  00028ADA  7677FF98          mov     #77FFh, AR1
  00028ADE  A02E98            mov     mmap(@AR7), AC0  ; XREF OUT: 0x0000002E:MMR_AR7
  00028AE1  14E0B0            aadd    AR6, AR3
  00028AE4  7B00019E          add     #1, AR6, AR1
  00028AE8  3190              || min AR1, AC0
  00028AEA  C06D0008          mov     AC0, *AR3(#8)
  00028AEE  22E0              mov     AR6, AC0
loc_28AF0:
  ; XREF IN: 0x00028A92(Code_Near_Jump)
  00028AF0  EBB908            mov     AC0, dbl(*AR5(short(#4)))
  00028AF3  C9B5              mov     AR1, *AR5(short(#2))
loc_28AF5:
  ; XREF IN: 0x00028A41(Code_Near_Jump)
  00028AF5  A9B5              mov     *AR5(short(#2)), AR1
  00028AF7  760038A8          mov     #38h, AR2
  00028AFB  C7B3              mov     T3, *AR5(short(#1))
  00028AFD  13A490            || cmp AR2 < AR1, TC1
  00028B00  3C9A              mov     #9, AR2
  00028B02  9EF4              xccpart !TC1
  00028B04  2EA9              max     AR2, AR1
  00028B06  76003898          mov     #38h, AR1
  00028B0A  9EE4              xccpart TC1
  00028B0C  C9B5              mov     AR1, *AR5(short(#2))
  00028B0E  3D14              || mov #1, T0
loc_28B10:
  ; XREF IN: 0x00028A45(Code_Near_Jump)
  00028B10  4E02              aadd    #2, SP
  00028B12  50F4              popboth XAR7
  00028B14  50E4              popboth XAR6
  00028B16  50D4              popboth XAR5
  00028B18  3A76              pop     T3, T2
  00028B1A  4804              ret
