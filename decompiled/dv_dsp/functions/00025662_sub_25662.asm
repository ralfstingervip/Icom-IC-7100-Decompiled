; ============================================================================
; Function: sub_25662
; Address:  0x00025662 - 0x0002577F (size=285 bytes, chunks=1)
; Callers (1):
;   <- 0x00025812 (sub_2577F) [Code_Near_Call]
; Callees (2):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
;   -> 0x00025629 (sub_25629) [Code_Near_Call]
; ============================================================================

sub_25662:
  ; XREF IN: 0x00025812(Code_Near_Call)
  00025662  3876              psh     T3, T2
  00025664  50D5              pshboth XAR5
  00025666  50E5              pshboth XAR6
  00025668  50F5              pshboth XAR7
  0002566A  4EEE              aadd    #-12h, SP
  0002566C  7A20000A          mov     #2000h << #16, AC0
  00025670  EC01DE            amar    *AR0, XAR5
  00025673  EC21EE            amar    *AR1, XAR6
  00025676  C414              mov     T0, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  00025678  C516              mov     T1, AC1L  ; XREF OUT: 0x00000016:MMR_AC1L
  0002567A  EC1A9E            amar    AC1G, XAR1  ; XREF OUT: 0x0000001A:MMR_AC1G
  0002567D  CC18              mov     AR4, AC1H  ; XREF OUT: 0x00000018:MMR_AC1H
  0002567F  3F48              || mov #-4, AR0
  00025681  EB10A5            mov     XAR2, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00025684  3E34              mov     #-3, T0
  00025686  23B5              || mov AR3, T1
  00025688  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  0002568C  A51A              mov     AC1G, T1  ; XREF OUT: 0x0000001A:MMR_AC1G
  0002568E  42F5              sub     #0Fh, T1
  00025690  5240              mov     T0, hi(AC0)
  00025692  5C05              sfts    AC0, T1
  00025694  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00025697  4450              sfts    AC0, #1
  00025699  ED0000            add     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0002569C  4406              mov     hi(AC0), T2
  0002569E  3C03              mov     #0, AC3
  000256A0  4016              add     #1, T2
  000256A2  3C17              mov     #1, T3
  000256A4  126870            cmp     T2 >= T3, TC1
  000256A7  4013              add     #1, AC3
  000256A9  9EE4              xccpart TC1
  000256AB  4457              sfts    T3, #1
  000256AD  126870            cmp     T2 >= T3, TC1
  000256B0  4013              add     #1, AC3
  000256B2  9EE4              xccpart TC1
  000256B4  4457              sfts    T3, #1
  000256B6  126870            cmp     T2 >= T3, TC1
  000256B9  4013              add     #1, AC3
  000256BB  9EE4              xccpart TC1
  000256BD  3437              neg     AC3, T3
  000256BF  C722              mov     T3, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  000256C1  D61403            add     AC0G, AC3, AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  000256C4  C014              mov     AC0, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  000256C6  D61603            add     AC1L, AC3, AC0  ; XREF OUT: 0x00000016:MMR_AC1L
  000256C9  C016              mov     AC0, AC1L  ; XREF OUT: 0x00000016:MMR_AC1L
  000256CB  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  000256CE  4450              sfts    AC0, #1
  000256D0  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  000256D3  3D89              || mov #8, AR1
  000256D5  3C00              mov     #0, AC0
  000256D7  C91C              mov     AR1, T3  ; XREF OUT: 0x0000001C:word_1C
  000256D9  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  000256DC  3C0B              mov     #0, AR3
loc_256DE:
  ; XREF IN: 0x0002576F(Code_Near_Jump)
  000256DE  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000256E1  ED0800            add     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  000256E4  1A0010            or      #0, AC0, AC1
  000256E7  540B              round   AC0
  000256E9  A918              mov     AC1H, AR1  ; XREF OUT: 0x00000018:MMR_AC1H
  000256EB  450A              || mov hi(AC0), AR2
  000256ED  1298A0            cmp     AR1 >= AR2, TC1
  000256F0  22B9              mov     AR3, AR1
  000256F2  5090              sftl    AR1, #1
  000256F4  ECC1FE            amar    *AR6, XAR7
  000256F7  47A3              || bset M40
  000256F9  B018              mov     AC1H << #16, AC0  ; XREF OUT: 0x00000018:MMR_AC1H
  000256FB  9EF4              xccpart !TC1
  000256FD  3C00              mov     #0, AC0
  000256FF  4506              || mov hi(AC0), T2
  00025701  EB0818            mov     AC1, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00025704  26B6              sub     AR3, T2
  00025706  1490F0            aadd    AR1, AR7
  00025709  042614            bcc     loc_25720, T2 < #0  ; XREF OUT: 0x00025720:loc_25720
  0002570C  ED10BF            mov     dbl(AC0L), XAR3  ; XREF OUT: 0x00000010:MMR_AC0L
  0002570F  526E              mov     T2, BRC0
  00025711  A522              mov     AR1, T1  ; XREF OUT: 0x00000022:MMR_AR1
  00025713  1490B0            aadd    AR1, AR3
  00025716  0F0005            || rptb loc_2571E  ; XREF OUT: 0x0002571E:loc_2571E
  00025719  ED6338            mov     dbl(*AR3+), AC3
  0002571C  5CF5              sfts    AC3, T1
loc_2571E:
  ; XREF IN: 0x00025716(Data_Informational)
  0002571E  2430              add     AC3, AC0
loc_25720:
  ; XREF IN: 0x00025709(Code_Near_Jump)
  00025720  100930            mant    AC0, AC0
  00025723  A916              mov     AC1L, AR1  ; XREF OUT: 0x00000016:MMR_AC1L
  00025725  EB0C08            mov     AC0, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00025728  2579              || add T3, AR1
  0002572A  3C00              mov     #0, AC0
  0002572C  2397              || mov AR1, T3
  0002572E  A90C              mov     ST0, AR1  ; XREF OUT: 0x0000000C:dword_C
  00025730  C91E              mov     AR1, TRN0  ; XREF OUT: 0x0000001E:MMR_TRN0
  00025732  6726              bcc     loc_25742, T2 < #0  ; XREF OUT: 0x00025742:loc_25742
  00025734  526E              mov     T2, BRC0
  00025736  A522              mov     AR1, T1  ; XREF OUT: 0x00000022:MMR_AR1
  00025738  0E0005            rptb    loc_25740  ; XREF OUT: 0x00025740:loc_25740
  0002573B  EDE338            mov     dbl(*AR7+), AC3
  0002573E  5CF5              sfts    AC3, T1
loc_25740:
  ; XREF IN: 0x00025738(Data_Informational)
  00025740  2430              add     AC3, AC0
loc_25742:
  ; XREF IN: 0x00025732(Code_Near_Jump)
  00025742  100920            mant    AC0, AC0
  00025745  A914              mov     AC0G, AR1  ; XREF OUT: 0x00000014:MMR_AC0G
  00025747  2375              || mov T3, T1
  00025749  4408              mov     hi(AC0), AR0
  0002574B  2469              add     T2, AR1
  0002574D  A41E              mov     TRN0, T0  ; XREF OUT: 0x0000001E:MMR_TRN0
  0002574F  47A2              || bclr M40
  00025751  08FED5            call    sub_25629  ; XREF OUT: 0x00025629:sub_25629
  00025754  ED0808            mov     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00025757  F71CFFFF          add     #-1, T3  ; XREF OUT: 0x0000001C:word_1C
  0002575B  A9A1              mov     *AR5, AR1
  0002575D  ED0002            sub     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00025760  134890            || cmp T0 >= AR1, TC1
  00025763  C4A1              mov     T0, *AR5
  00025765  9E74              || xcc !TC1
  00025767  A91C              mov     T3, AR1  ; XREF OUT: 0x0000001C:word_1C
  00025769  550B              || round AC0
  0002576B  B4A3              amar    *AR5+
  0002576D  450B              || mov hi(AC0), AR3
  0002576F  6D19FF6B          bcc     loc_256DE, AR1 != #0  ; XREF OUT: 0x000256DE:loc_256DE
  00025773  4E12              aadd    #12h, SP
  00025775  50F4              popboth XAR7
  00025777  50E4              popboth XAR6
  00025779  50D4              popboth XAR5
  0002577B  3A76              pop     T3, T2
  0002577D  4804              ret
