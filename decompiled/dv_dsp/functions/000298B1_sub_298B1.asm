; ============================================================================
; Function: sub_298B1
; Address:  0x000298B1 - 0x00029A46 (size=405 bytes, chunks=1)
; Callers (1):
;   <- 0x00024D2F (sub_24CE8) [Code_Near_Call]
; Callees (7):
;   -> 0x00020DE7 (sub_20DE7) [Code_Near_Call]
;   -> 0x00020E07 (sub_20E07) [Code_Near_Call]
;   -> 0x00020D15 (sub_20D15) [Code_Near_Call]
;   -> 0x00022FE6 (sub_22FE6) [Code_Near_Call]
;   -> 0x00022A89 (sub_22A89) [Code_Near_Call]
;   -> 0x0002B0A8 (sub_2B0A8) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_298B1:
  ; XREF IN: 0x00024D2F(Code_Near_Call)
  000298B1  3876              psh     T3, T2
  000298B3  50D5              pshboth XAR5
  000298B5  50F5              pshboth XAR7
  000298B7  50E5              pshboth XAR6
  000298B9  F79AFE8498        add     #-17Ch, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  000298BE  EC21DE            amar    *AR1, XAR5
  000298C1  ECA1BE            amar    *AR5, XAR3
  000298C4  B46F0327          amar    *+AR3(#327h)
  000298C8  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  000298CB  EBCDB5009C        mov     XAR3, dbl(*AR6(#9Ch))
  000298D0  1428B4            aadd    #28h, AR3
  000298D3  EBCDB5009E        mov     XAR3, dbl(*AR6(#9Eh))
  000298D8  ECA1BE            amar    *AR5, XAR3
  000298DB  B46F031D          amar    *+AR3(#31Dh)
  000298DF  EBCDB500A0        mov     XAR3, dbl(*AR6(#0A0h))
  000298E4  1405B4            aadd    #5, AR3
  000298E7  EBCDB500A2        mov     XAR3, dbl(*AR6(#0A2h))
  000298EC  ECA1BE            amar    *AR5, XAR3
  000298EF  140CB4            aadd    #0Ch, AR3
  000298F2  EBCDB500A6        mov     XAR3, dbl(*AR6(#0A6h))
  000298F7  ECA1BE            amar    *AR5, XAR3
  000298FA  B46F0312          amar    *+AR3(#312h)
  000298FE  EBCDB500A8        mov     XAR3, dbl(*AR6(#0A8h))
  00029903  ECA1BE            amar    *AR5, XAR3
  00029906  B46F037C          amar    *+AR3(#37Ch)
  0002990A  EBCDB500AA        mov     XAR3, dbl(*AR6(#0AAh))
  0002990F  7A00020A          mov     #2 << #16, AC0
  00029913  A9AD03DE          mov     *AR5(#3DEh), AR1
  00029917  1414B4            aadd    #14h, AR3
  0002991A  EBCDB500AC        mov     XAR3, dbl(*AR6(#0ACh))
  0002991F  7E757300          or      #7573h, AC0, AC0
  00029923  C9CD00AE          mov     AR1, *AR6(#0AEh)
  00029927  EBCD0800B4        mov     AC0, dbl(*AR6(#0B4h))
  0002992C  ECA1BE            amar    *AR5, XAR3
  0002992F  2346              || mov T0, T2
  00029931  B46F0437          amar    *+AR3(#437h)
  00029935  EBCDB500B0        mov     XAR3, dbl(*AR6(#0B0h))
  0002993A  A9AD03E0          mov     *AR5(#3E0h), AR1
  0002993E  EC01FE            amar    *AR0, XAR7
  00029941  2360              || mov T2, AC0
  00029943  AAAD0318          mov     *AR5(#318h), AR2
  00029947  ECA1BE            amar    *AR5, XAR3
  0002994A  11053A            || sfts AC0, #-6
  0002994D  B46F0991          amar    *+AR3(#991h)
  00029951  C9CD00B7          mov     AR1, *AR6(#0B7h)
  00029955  EBCDB500B2        mov     XAR3, dbl(*AR6(#0B2h))
  0002995A  FBCDFE8700B6      mov     #-179h, *AR6(#0B6h)
  00029960  CACD00A4          mov     AR2, *AR6(#0A4h)
  00029964  A9AD0459          mov     *AR5(#459h), AR1
  00029968  ECA1BE            amar    *AR5, XAR3
  0002996B  190100            || and #1, AC0, AC0
  0002996E  C0CD00AF          mov     AC0, *AR6(#0AFh)
  00029972  B46F03BC          amar    *+AR3(#3BCh)
  00029976  C9CD00B8          mov     AR1, *AR6(#0B8h)
  0002997A  EBCDB5017A        mov     XAR3, dbl(*AR6(#17Ah))
  0002997F  EDCD8F017A        mov     dbl(*AR6(#17Ah)), XAR0
  00029984  6C020DE7          call    sub_20DE7  ; XREF OUT: 0x00020DE7:sub_20DE7
  00029988  EC1C68            btst    @0Eh, T2, TC1
  0002998B  ECA1AE            amar    *AR5, XAR2
  0002998E  2347              || mov T0, T3
  00029990  B44F0A56          amar    *+AR2(#0A56h)
  00029994  046458            bcc     loc_299EF, TC1  ; XREF OUT: 0x000299EF:loc_299EF
  00029997  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002999A  EC069E            amar    ST1_55, XAR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002999D  6C020E07          call    sub_20E07  ; XREF OUT: 0x00020E07:sub_20E07
  000299A1  041453            bcc     loc_299F7, T0 != #0  ; XREF OUT: 0x000299F7:loc_299F7
  000299A4  04171C            bcc     loc_299C3, T3 != #0  ; XREF OUT: 0x000299C3:loc_299C3
  000299A7  EC1668            btst    @0Bh, T2, TC1
  000299AA  047416            bcc     loc_299C3, !TC1  ; XREF OUT: 0x000299C3:loc_299C3
  000299AD  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  000299B0  EDCD9F017A        mov     dbl(*AR6(#17Ah)), XAR1
  000299B5  B40F008C          amar    *+AR0(#8Ch)
  000299B9  6C020D15          call    sub_20D15  ; XREF OUT: 0x00020D15:sub_20D15
  000299BD  2246              mov     T0, T2
  000299BF  4A05              b       loc_299C8  ; XREF OUT: 0x000299C8:loc_299C8
  000299C1  3D24              || mov #2, T0
loc_299C3:
  ; XREF IN: 0x000299A4(Code_Near_Jump), 0x000299AA(Code_Near_Jump)
  000299C3  3C14              mov     #1, T0
  000299C5  1A0267            or      #2, T3, T2
loc_299C8:
  ; XREF IN: 0x000299BF(Code_Near_Jump)
  000299C8  EC00BE            amar    IER0, XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  000299CB  EC00CE            amar    IER0, XAR4  ; XREF OUT: 0x00000000:MMR_IER0
  000299CE  B46F009C          amar    *+AR3(#9Ch)
  000299D2  EC089E            amar    ST3_55, XAR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  000299D5  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000299D8  EC90AE            amar    DBIER1, XAR2  ; XREF OUT: 0x00000090:MMR_DBIER1
  000299DB  ECE18E            amar    *AR7, XAR0
  000299DE  B48F008C          amar    *+AR4(#8Ch)
  000299E2  ECA1BE            amar    *AR5, XAR3
  000299E5  B46F045A          amar    *+AR3(#45Ah)
  000299E9  6C022FE6          call    sub_22FE6  ; XREF OUT: 0x00022FE6:sub_22FE6
  000299ED  4A24              b       loc_29A13  ; XREF OUT: 0x00029A13:loc_29A13
loc_299EF:
  ; XREF IN: 0x00029994(Code_Near_Jump)
  000299EF  A955              mov     *AR2(short(#2)), AR1
  000299F1  C904              mov     AR1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  000299F3  A953              mov     *AR2(short(#1)), AR1
  000299F5  C906              mov     AR1, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
loc_299F7:
  ; XREF IN: 0x000299A1(Code_Near_Jump)
  000299F7  ECA1BE            amar    *AR5, XAR3
  000299FA  EC089E            amar    ST3_55, XAR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  000299FD  EC90AE            amar    DBIER1, XAR2  ; XREF OUT: 0x00000090:MMR_DBIER1
  00029A00  A404              mov     ST0_55, T0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029A02  A506              mov     ST1_55, T1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00029A04  ECE18E            amar    *AR7, XAR0
  00029A07  B46F045A          amar    *+AR3(#45Ah)
  00029A0B  6C022A89          call    sub_22A89  ; XREF OUT: 0x00022A89:sub_22A89
  00029A0F  7E800267          or      #8002h, T3, T2
loc_29A13:
  ; XREF IN: 0x000299ED(Code_Near_Jump)
  00029A13  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00029A16  ECE19E            amar    *AR7, XAR1
  00029A19  3D14              || mov #1, T0
  00029A1B  B40F00BA          amar    *+AR0(#0BAh)
  00029A1F  6C02B0A8          call    sub_2B0A8  ; XREF OUT: 0x0002B0A8:sub_2B0A8
  00029A23  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00029A26  76004848          mov     #48h, T0
  00029A2A  ECE18E            amar    *AR7, XAR0
  00029A2D  B42F00BA          amar    *+AR1(#0BAh)
  00029A31  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00029A35  F79A017C98        add     #17Ch, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00029A3A  50E4              popboth XAR6
  00029A3C  50F4              popboth XAR7
  00029A3E  2264              mov     T2, T0
  00029A40  50D4              popboth XAR5
  00029A42  3A76              pop     T3, T2
  00029A44  4804              ret
