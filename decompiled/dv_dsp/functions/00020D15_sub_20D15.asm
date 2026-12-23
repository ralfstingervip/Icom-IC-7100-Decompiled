; ============================================================================
; Function: sub_20D15
; Address:  0x00020D15 - 0x00020DE7 (size=210 bytes, chunks=1)
; Callers (1):
;   <- 0x000299B9 (sub_298B1) [Code_Near_Call]
; Callees (1):
;   -> 0x0002410F (sub_2410F) [Code_Near_Call]
; ============================================================================

sub_20D15:
  ; XREF IN: 0x000299B9(Code_Near_Call)
  00020D15  3876              psh     T3, T2
  00020D17  50D5              pshboth XAR5
  00020D19  50E5              pshboth XAR6
  00020D1B  76001078          mov     #10h, T3
  00020D1F  51F5              || pshboth XAR7
  00020D21  EC21EE            amar    *AR1, XAR6
  00020D24  4EFC              aadd    #-4, SP
  00020D26  76FC0098          mov     #-400h, AR1
  00020D2A  EC01FE            amar    *AR0, XAR7
  00020D2D  ECC1DE            amar    *AR6, XAR5
  00020D30  3D00              || mov #0, AC0
  00020D32  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00020D35  1429D4            aadd    #29h, AR5
loc_20D38:
  ; XREF IN: 0x00020D9B(Code_Near_Jump)
  00020D38  A5AD0010          mov     *AR5(#10h), T1
  00020D3C  4255              sub     #5, T1
  00020D3E  B0A3              mov     *AR5+ << #16, AC0
  00020D40  7A78000A          mov     #7800h << #16, AC0
  00020D44  5D45              || sfts AC0, T1, AC1
  00020D46  2410              add     AC1, AC0
  00020D48  5291              mov     AR1, hi(AC1)
  00020D4A  EB0418            mov     AC1, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020D4D  ED0402            sub     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020D50  4506              || mov hi(AC0), T2
  00020D52  4409              mov     hi(AC0), AR1
  00020D54  76006698          mov     #66h, AR1
  00020D58  2390              || mov AR1, AC0
  00020D5A  2E90              max     AR1, AC0
  00020D5C  3D58              || mov #5, AR0
  00020D5E  2204              mov     AC0, T0
  00020D60  3D55              || mov #5, T1
  00020D62  6C02410F          call    sub_2410F  ; XREF OUT: 0x0002410F:sub_2410F
  00020D66  7A021D1A          mov     #21Dh << #16, AC1
  00020D6A  5340              || mov T0, hi(AC0)
  00020D6C  2610              sub     AC1, AC0
  00020D6E  4404              mov     hi(AC0), T0
  00020D70  6554              bcc     loc_20D7C, T0 >= #0  ; XREF OUT: 0x00020D7C:loc_20D7C
  00020D72  5241              mov     T0, hi(AC1)
  00020D74  5260              mov     T2, hi(AC0)
  00020D76  4793              || bset SATD
  00020D78  2410              add     AC1, AC0
  00020D7A  4406              mov     hi(AC0), T2
loc_20D7C:
  ; XREF IN: 0x00020D70(Code_Near_Jump)
  00020D7C  C6E3              mov     T2, *AR7+
  00020D7E  2361              || mov T2, AC1
  00020D80  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00020D83  4792              || bclr SATD
  00020D85  EC31BE400000      amar    *(#400000h), XAR3  ; XREF OUT: 0x00800000
  00020D8B  2410              add     AC1, AC0
  00020D8D  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00020D90  90B1              mov     XAR3, AC1
  00020D92  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020D95  2610              sub     AC1, AC0
  00020D97  4217              sub     #1, T3
  00020D99  4409              mov     hi(AC0), AR1
  00020D9B  04179A            bcc     loc_20D38, T3 != #0  ; XREF OUT: 0x00020D38:loc_20D38
  00020D9E  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  00020DA4  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00020DA7  90B1              mov     XAR3, AC1
  00020DA9  121400            cmp     AC1 < AC0, TC1
  00020DAC  76400098          mov     #4000h, AR1
  00020DB0  76200098          mov     #2000h, AR1
  00020DB4  9EE4              xccpart TC1
  00020DB6  2290              mov     AR1, AC0
  00020DB8  104505            sfts    AC0, #5, AC1
  00020DBB  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00020DBE  114401            || sub AC0 << #1, AC1
  00020DC1  EDCD020020        sub     dbl(*AR6(#20h)), AC0
  00020DC6  100506            sfts    AC0, #6
  00020DC9  2410              add     AC1, AC0
  00020DCB  6650              bcc     loc_20DD9, AC0 >= #0  ; XREF OUT: 0x00020DD9:loc_20DD9
  00020DCD  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00020DD0  EBCD080020        mov     AC0, dbl(*AR6(#20h))
  00020DD5  4A02              b       loc_20DDB  ; XREF OUT: 0x00020DDB:loc_20DDB
  00020DD7  3D24              || mov #2, T0
loc_20DD9:
  ; XREF IN: 0x00020DCB(Code_Near_Jump)
  00020DD9  3C04              mov     #0, T0
loc_20DDB:
  ; XREF IN: 0x00020DD5(Code_Near_Jump)
  00020DDB  4E04              aadd    #4, SP
  00020DDD  50F4              popboth XAR7
  00020DDF  50E4              popboth XAR6
  00020DE1  50D4              popboth XAR5
  00020DE3  3A76              pop     T3, T2
  00020DE5  4804              ret
