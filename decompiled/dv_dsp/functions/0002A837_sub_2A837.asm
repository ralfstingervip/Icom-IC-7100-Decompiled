; ============================================================================
; Function: sub_2A837
; Address:  0x0002A837 - 0x0002A937 (size=256 bytes, chunks=1)
; Callers (1):
;   <- 0x00022F55 (sub_22EE6) [Code_Near_Call]
; ============================================================================

sub_2A837:
  ; XREF IN: 0x00022F55(Code_Near_Call)
  0002A837  224C              mov     T0, AR4
  0002A839  3976              || psh T3, T2
  0002A83B  4EFF              aadd    #-1, SP
  0002A83D  043560            bcc     loc_2A8A0, T1 <= #0  ; XREF OUT: 0x0002A8A0:loc_2A8A0
  0002A840  225B              mov     T1, AR3
  0002A842  7C00016B          sub     #1, AR3, T2
  0002A846  76199A78          mov     #199Ah, T3
  0002A84A  EC21BE            amar    *AR1, XAR3
  0002A84D  1460B0            aadd    T2, AR3
  0002A850  AB61              mov     *AR3, AR3
  0002A852  12B870            cmp     AR3 >= T3, TC1
  0002A855  046448            bcc     loc_2A8A0, TC1  ; XREF OUT: 0x0002A8A0:loc_2A8A0
  0002A858  2254              mov     T1, T0
  0002A85A  B12B              mov     *AR1(T0) << #16, AC1
  0002A85C  53B0              || mov AR3, hi(AC0)
  0002A85E  10553F            sfts    AC1, #-1
  0002A861  120810            cmp     AC0 >= AC1, TC1
  0002A864  046439            bcc     loc_2A8A0, TC1  ; XREF OUT: 0x0002A8A0:loc_2A8A0
  0002A867  225B              mov     T1, AR3
  0002A869  7B00014B          add     #1, AR3, T0
  0002A86D  B12B              mov     *AR1(T0) << #16, AC1
  0002A86F  10553F            sfts    AC1, #-1
  0002A872  120810            cmp     AC0 >= AC1, TC1
  0002A875  046428            bcc     loc_2A8A0, TC1  ; XREF OUT: 0x0002A8A0:loc_2A8A0
  0002A878  2264              mov     T2, T0
  0002A87A  B00B              mov     *AR0(T0) << #16, AC0
  0002A87C  2354              || mov T1, T0
  0002A87E  B00B              mov     *AR0(T0) << #16, AC0
  0002A880  11453F            || sfts AC0, #-1, AC1
  0002A883  1A0020            or      #0, AC0, AC2
  0002A886  2612              sub     AC1, AC2
  0002A888  10A500            sfts    AC2, #0
  0002A88B  4793              || bset SATD
  0002A88D  4692              bclr    SATD
  0002A88F  3322              || abs AC2
  0002A891  10553E            sfts    AC1, #-2
  0002A894  122810            cmp     AC2 >= AC1, TC1
  0002A897  63E4              bcc     loc_2A8A0, TC1  ; XREF OUT: 0x0002A8A0:loc_2A8A0
  0002A899  4450              sfts    AC0, #1
loc_2A89B:
  ; XREF IN: 0x0002A913(Code_Near_Jump)
  0002A89B  060078            b       loc_2A918  ; XREF OUT: 0x0002A918:loc_2A918
  0002A89E  4504              || mov hi(AC0), T0
loc_2A8A0:
  ; XREF IN: 0x0002A83D(Code_Near_Jump), 0x0002A855(Code_Near_Jump), 0x0002A864(Code_Near_Jump), 0x0002A875(Code_Near_Jump), 0x0002A897(Code_Near_Jump)
  0002A8A0  2254              mov     T1, T0
  0002A8A2  76333468          mov     #3334h, T2
  0002A8A6  AB2B              mov     *AR1(T0), AR3
  0002A8A8  12B460            cmp     AR3 < T2, TC1
  0002A8AB  046468            bcc     loc_2A916, TC1  ; XREF OUT: 0x0002A916:loc_2A916
  0002A8AE  22A4              mov     AR2, T0
  0002A8B0  76333358          mov     #3333h, T1
  0002A8B4  AB2B              mov     *AR1(T0), AR3
  0002A8B6  12B450            cmp     AR3 < T1, TC1
  0002A8B9  046421            bcc     loc_2A8DD, TC1  ; XREF OUT: 0x0002A8DD:loc_2A8DD
  0002A8BC  160039            mov     #3, BRC0
  0002A8BF  EC21BE            amar    *AR1, XAR3
  0002A8C2  3D16              || mov #1, T2
  0002A8C4  AA21              mov     *AR1, AR2
  0002A8C6  3D04              || mov #0, T0
  0002A8C8  B463              amar    *AR3+
  0002A8CA  4B8B              || rptblocal loc_2A8D7  ; XREF OUT: 0x0002A8D7:loc_2A8D7
  0002A8CC  A563              mov     *AR3+, T1
  0002A8CE  1258A0            cmp     T1 >= AR2, TC1
  0002A8D1  2264              mov     T2, T0
  0002A8D3  9EF4              xccpart !TC1
  0002A8D5  4016              add     #1, T2
loc_2A8D7:
  ; XREF IN: 0x0002A8CA(Data_Informational)
  0002A8D7  AA2B              mov     *AR1(T0), AR2
  0002A8D9  9E74              || xcc !TC1
  0002A8DB  4A02              b       loc_2A8DF  ; XREF OUT: 0x0002A8DF:loc_2A8DF
loc_2A8DD:
  ; XREF IN: 0x0002A8B9(Code_Near_Jump)
  0002A8DD  AA2B              mov     *AR1(T0), AR2
loc_2A8DF:
  ; XREF IN: 0x0002A8DB(Code_Near_Jump)
  0002A8DF  76333398          mov     #3333h, AR1
  0002A8E3  12A490            cmp     AR2 < AR1, TC1
  0002A8E6  04642D            bcc     loc_2A916, TC1  ; XREF OUT: 0x0002A916:loc_2A916
  0002A8E9  EC01BE            amar    *AR0, XAR3
  0002A8EC  170039            || mov #3, BRC0
  0002A8EF  B001              mov     *AR0 << #16, AC0
  0002A8F1  3D14              || mov #1, T0
  0002A8F3  B463              amar    *AR3+
  0002A8F5  4B9A              || rptblocal loc_2A911  ; XREF OUT: 0x0002A911:loc_2A911
  0002A8F7  D8639C            sub     AR4, *AR3+, AR1
  0002A8FA  4657              bset    SATA
  0002A8FC  329A              abs     AR1, AR2
  0002A8FE  4656              bclr    SATA
  0002A900  4409              mov     hi(AC0), AR1
  0002A902  26C9              sub     AR4, AR1
  0002A904  4657              bset    SATA
  0002A906  3299              abs     AR1
  0002A908  12A890            cmp     AR2 >= AR1, TC1
  0002A90B  4656              bclr    SATA
  0002A90D  B00B              mov     *AR0(T0) << #16, AC0
  0002A90F  9E74              || xcc !TC1
loc_2A911:
  ; XREF IN: 0x0002A8F5(Data_Informational)
  0002A911  4014              add     #1, T0
  0002A913  06FF85            b       loc_2A89B  ; XREF OUT: 0x0002A89B:loc_2A89B
loc_2A916:
  ; XREF IN: 0x0002A8AB(Code_Near_Jump), 0x0002A8E6(Code_Near_Jump)
  0002A916  A40B              mov     *AR0(T0), T0
loc_2A918:
  ; XREF IN: 0x0002A89B(Code_Near_Jump)
  0002A918  766BCA98          mov     #6BCAh, AR1
  0002A91C  129440            cmp     AR1 < T0, TC1
  0002A91F  6664              bcc     loc_2A92D, TC1  ; XREF OUT: 0x0002A92D:loc_2A92D
  0002A921  76107998          mov     #1079h, AR1
  0002A925  2240              mov     T0, AC0
  0002A927  2E90              max     AR1, AC0
  0002A929  2204              mov     AC0, T0
  0002A92B  4A04              b       loc_2A931  ; XREF OUT: 0x0002A931:loc_2A931
loc_2A92D:
  ; XREF IN: 0x0002A91F(Code_Near_Jump)
  0002A92D  766BCA48          mov     #6BCAh, T0
loc_2A931:
  ; XREF IN: 0x0002A92B(Code_Near_Jump)
  0002A931  4E01              aadd    #1, SP
  0002A933  3A76              pop     T3, T2
  0002A935  4804              ret
