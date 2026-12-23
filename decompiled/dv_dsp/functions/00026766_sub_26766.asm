; ============================================================================
; Function: sub_26766
; Address:  0x00026766 - 0x0002682F (size=201 bytes, chunks=1)
; Callers (1):
;   <- 0x00026953 (sub_26916) [Code_Near_Call]
; Callees (4):
;   -> 0x0002668F (sub_2668F) [Code_Near_Call]
;   -> 0x0002B624 (sub_2B624) [Code_Near_Call]
;   -> 0x0002B566 (sub_2B566) [Code_Near_Call]
;   -> 0x0002A734 (sub_2A734) [Code_Near_Call]
; ============================================================================

sub_26766:
  ; XREF IN: 0x00026953(Code_Near_Call)
  00026766  3876              psh     T3, T2
  00026768  50D5              pshboth XAR5
  0002676A  50E5              pshboth XAR6
  0002676C  50F5              pshboth XAR7
  0002676E  4EE0              aadd    #-20h, SP
  00026770  EB28B5            mov     XAR3, dbl(AR4)  ; XREF OUT: 0x00000028:MMR_AR4
  00026773  EB3085            mov     XAR0, dbl(SP)  ; XREF OUT: 0x00000030:word_30
  00026776  ED30BF            mov     dbl(SP), XAR3  ; XREF OUT: 0x00000030:word_30
  00026779  EB2C95            mov     XAR1, dbl(AR6)  ; XREF OUT: 0x0000002C:MMR_AR6
  0002677C  ED61BF            mov     dbl(*AR3), XAR3
  0002677F  EB34B5            mov     XAR3, dbl(BRC0)  ; XREF OUT: 0x00000034:MMR_BRC0
  00026782  ED2CBF            mov     dbl(AR6), XAR3  ; XREF OUT: 0x0000002C:MMR_AR6
  00026785  ED28FF            mov     dbl(AR4), XAR7  ; XREF OUT: 0x00000028:MMR_AR4
  00026788  EC41DE            amar    *AR2, XAR5
  0002678B  3D07              || mov #0, T3
  0002678D  EB24C5            mov     XAR4, dbl(AR2)  ; XREF OUT: 0x00000024:MMR_AR2
  00026790  2346              || mov T0, T2
  00026792  ED61EF            mov     dbl(*AR3), XAR6
loc_26795:
  ; XREF IN: 0x00026807(Code_Near_Jump)
  00026795  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00026798  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002679B  ECC1AE            amar    *AR6, XAR2
  0002679E  2364              || mov T2, T0
  000267A0  08FEEC            call    sub_2668F  ; XREF OUT: 0x0002668F:sub_2668F
  000267A3  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  000267A5  D6A199            add     *AR5, AR1
  000267A8  EB3808            mov     AC0, dbl(REA0L)  ; XREF OUT: 0x00000038:dword_38
  000267AB  C9A1              mov     AR1, *AR5
  000267AD  6397              bcc     loc_267B6, T3 != #0  ; XREF OUT: 0x000267B6:loc_267B6
  000267AF  ED24BF            mov     dbl(AR2), XAR3  ; XREF OUT: 0x00000024:MMR_AR2
  000267B2  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  000267B4  C97D              mov     AR1, *AR3(short(#6))
loc_267B6:
  ; XREF IN: 0x000267AD(Code_Near_Jump)
  000267B6  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000267B9  ED3818            mov     dbl(REA0L), AC1  ; XREF OUT: 0x00000038:dword_38
  000267BC  76001848          mov     #18h, T0
  000267C0  2D10              || xor AC1, AC0
  000267C2  6C02B624          call    sub_2B624  ; XREF OUT: 0x0002B624:sub_2B624
  000267C6  C4E3              mov     T0, *AR7+
  000267C8  ED3808            mov     dbl(REA0L), AC0  ; XREF OUT: 0x00000038:dword_38
  000267CB  100534            sfts    AC0, #-12
  000267CE  7D0FFF00          and     #0FFFh, AC0, AC0
  000267D2  C03C              mov     AC0, XPC  ; XREF OUT: 0x0000003C:dword_3C
  000267D4  041718            bcc     loc_267EF, T3 != #0  ; XREF OUT: 0x000267EF:loc_267EF
  000267D7  ECC18E            amar    *AR6, XAR0
  000267DA  A53C              mov     XPC, T1  ; XREF OUT: 0x0000003C:dword_3C
  000267DC  3D10              || mov #1, AC0
  000267DE  76001848          mov     #18h, T0
  000267E2  141884            aadd    #18h, AR0
  000267E5  5D09              || sfts AC0, T2
  000267E7  7C000190          sub     #1, AC0, AR1
  000267EB  6C02B566          call    sub_2B566  ; XREF OUT: 0x0002B566:sub_2B566
loc_267EF:
  ; XREF IN: 0x000267D4(Code_Near_Jump)
  000267EF  ED348F            mov     dbl(BRC0), XAR0  ; XREF OUT: 0x00000034:MMR_BRC0
  000267F2  A43C              mov     XPC, T0  ; XREF OUT: 0x0000003C:dword_3C
  000267F4  3DC5              || mov #0Ch, T1
  000267F6  6C02A734          call    sub_2A734  ; XREF OUT: 0x0002A734:sub_2A734
  000267FA  3C29              mov     #2, AR1
  000267FC  4017              add     #1, T3
  000267FE  127490            cmp     T3 < AR1, TC1
  00026801  8E34EB148518      mov     XAR0, dbl(BRC0)  ; XREF OUT: 0x00000034:MMR_BRC0
  00026807  04648B            bcc     loc_26795, TC1  ; XREF OUT: 0x00026795:loc_26795
  0002680A  ED28BF            mov     dbl(AR4), XAR3  ; XREF OUT: 0x00000028:MMR_AR4
  0002680D  A973              mov     *AR3(short(#1)), AR1
  0002680F  ED24BF            mov     dbl(AR2), XAR3  ; XREF OUT: 0x00000024:MMR_AR2
  00026812  C97F              mov     AR1, *AR3(short(#7))
  00026814  ED30BF            mov     dbl(SP), XAR3  ; XREF OUT: 0x00000030:word_30
  00026817  ED34AF            mov     dbl(BRC0), XAR2  ; XREF OUT: 0x00000034:MMR_BRC0
  0002681A  EB61A5            mov     XAR2, dbl(*AR3)
  0002681D  ED2CBF            mov     dbl(AR6), XAR3  ; XREF OUT: 0x0000002C:MMR_AR6
  00026820  EB61E5            mov     XAR6, dbl(*AR3)
  00026823  4E20              aadd    #20h, SP
  00026825  50F4              popboth XAR7
  00026827  50E4              popboth XAR6
  00026829  50D4              popboth XAR5
  0002682B  3A76              pop     T3, T2
  0002682D  4804              ret
