; ============================================================================
; Function: sub_279B2
; Address:  0x000279B2 - 0x00027A8E (size=220 bytes, chunks=1)
; Callers (1):
;   <- 0x00027630 (sub_27573) [Code_Near_Call]
; Callees (1):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_279B2:
  ; XREF IN: 0x00027630(Code_Near_Call)
  000279B2  3876              psh     T3, T2
  000279B4  50D5              pshboth XAR5
  000279B6  50E5              pshboth XAR6
  000279B8  50F5              pshboth XAR7
  000279BA  4EF8              aadd    #-8, SP
  000279BC  EC01DE            amar    *AR0, XAR5
  000279BF  EC21FE            amar    *AR1, XAR7
  000279C2  EB04A5            mov     XAR2, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  000279C5  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000279C8  C50A              mov     T1, @MMR_ST3_55+2  ; XREF OUT: 0x0000000A
  000279CA  C408              mov     T0, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  000279CC  3D09              || mov #0, AR1
  000279CE  C90C              mov     AR1, ST0  ; XREF OUT: 0x0000000C:dword_C
  000279D0  3C07              mov     #0, T3
loc_279D2:
  ; XREF IN: 0x00027A7C(Code_Near_Jump)
  000279D2  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  000279D5  76002098          mov     #20h, AR1
  000279D9  127490            cmp     T3 < AR1, TC1
  000279DC  A561              mov     *AR3, T1
  000279DE  A80A              mov     @MMR_ST3_55+2, AR0  ; XREF OUT: 0x0000000A
  000279E0  66E4              bcc     loc_279EF, TC1  ; XREF OUT: 0x000279EF:loc_279EF
  000279E2  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  000279E5  10053E            sfts    AC0, #-2
  000279E8  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000279EB  7C002077          sub     #20h, T3
loc_279EF:
  ; XREF IN: 0x000279E0(Code_Near_Jump)
  000279EF  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  000279F1  180199            and     #1, AR1, AR1
  000279F4  041924            bcc     loc_27A1B, AR1 != #0  ; XREF OUT: 0x00027A1B:loc_27A1B
  000279F7  A40C              mov     ST0, T0  ; XREF OUT: 0x0000000C:dword_C
  000279F9  EC31BE00CB0D      amar    *(#word_1961A), XAR3  ; XREF OUT: 0x0001961A:word_1961A
  000279FF  F96B0F18          mov     *AR3(T0) << #15, AC1
  00027A03  7A20000A          mov     #2000h << #16, AC0
  00027A07  2410              add     AC1, AC0
  00027A09  4763              || bset FRCT
  00027A0B  100920            mant    AC0, AC0
  00027A0E  5804              mpy     T1, AC0
  00027A10  2468              add     T2, AR0
  00027A12  100910            mant    AC0, AC0
  00027A15  2458              add     T1, AR0
  00027A17  4405              mov     hi(AC0), T1
  00027A19  4018              add     #1, AR0
loc_27A1B:
  ; XREF IN: 0x000279F4(Code_Near_Jump)
  00027A1B  B0E3              mov     *AR7+ << #16, AC0
  00027A1D  100920            mant    AC0, AC0
  00027A20  5251              mov     T1, hi(AC1)
  00027A22  A408              mov     ST3_55, T0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00027A24  115910            || mant AC1, AC1
  00027A27  7B001077          add     #10h, T3
  00027A2B  2464              add     T2, T0
  00027A2D  2458              add     T1, AR0
  00027A2F  040136            bcc     loc_27A68, AC1 == #0  ; XREF OUT: 0x00027A68:loc_27A68
  00027A32  128840            cmp     AR0 >= T0, TC1
  00027A35  61E4              bcc     loc_27A3A, TC1  ; XREF OUT: 0x00027A3A:loc_27A3A
  00027A37  04102E            bcc     loc_27A68, AC0 != #0  ; XREF OUT: 0x00027A68:loc_27A68
loc_27A3A:
  ; XREF IN: 0x00027A35(Code_Near_Jump)
  00027A3A  124C80            cmp     T0 != AR0, TC1
  00027A3D  6364              bcc     loc_27A45, TC1  ; XREF OUT: 0x00027A45:loc_27A45
  00027A3F  120410            cmp     AC0 < AC1, TC1
  00027A42  047423            bcc     loc_27A68, !TC1  ; XREF OUT: 0x00027A68:loc_27A68
loc_27A45:
  ; XREF IN: 0x00027A3D(Code_Near_Jump)
  00027A45  4662              bclr    FRCT
  00027A47  EC0E9E            amar    ST1, XAR1  ; XREF OUT: 0x0000000E
  00027A4A  4515              || mov hi(AC1), T1
  00027A4C  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00027A50  A50E              mov     ST1, T1  ; XREF OUT: 0x0000000E
  00027A52  5240              mov     T0, hi(AC0)
  00027A54  5C05              sfts    AC0, T1
  00027A56  4793              || bset SATD
  00027A58  7A800000          add     #-8000h << #16, AC0
  00027A5C  4692              bclr    SATD
  00027A5E  79A99A00          mpyk    #-5666h, AC0
  00027A62  4450              sfts    AC0, #1
  00027A64  BCA3              mov     hi(AC0), *AR5+
  00027A66  4A03              b       loc_27A6B  ; XREF OUT: 0x00027A6B:loc_27A6B
loc_27A68:
  ; XREF IN: 0x00027A2F(Code_Near_Jump), 0x00027A37(Code_Near_Jump), 0x00027A42(Code_Near_Jump)
  00027A68  E6A300            mov     #0, *AR5+
loc_27A6B:
  ; XREF IN: 0x00027A66(Code_Near_Jump)
  00027A6B  F70C0001          add     #1, ST0  ; XREF OUT: 0x0000000C:dword_C
  00027A6F  760020A8          mov     #20h, AR2
  00027A73  A90C              mov     ST0, AR1  ; XREF OUT: 0x0000000C:dword_C
  00027A75  1294A0            cmp     AR1 < AR2, TC1
  00027A78  F7060001          add     #1, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00027A7C  6D64FF52          bcc     loc_279D2, TC1  ; XREF OUT: 0x000279D2:loc_279D2
  00027A80  4662              bclr    FRCT
  00027A82  4E08              aadd    #8, SP
  00027A84  50F4              popboth XAR7
  00027A86  50E4              popboth XAR6
  00027A88  50D4              popboth XAR5
  00027A8A  3A76              pop     T3, T2
  00027A8C  4804              ret
