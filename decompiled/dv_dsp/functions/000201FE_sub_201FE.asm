; ============================================================================
; Function: sub_201FE
; Address:  0x000201FE - 0x000202B2 (size=180 bytes, chunks=1)
; Callers (1):
;   <- 0x00020725 (sub_20500) [Code_Near_Call]
; Callees (2):
;   -> 0x00024585 (sub_24585) [Code_Near_Call]
;   -> 0x000241D2 (sub_241D2) [Code_Near_Call]
; ============================================================================

sub_201FE:
  ; XREF IN: 0x00020725(Code_Near_Call)
  000201FE  3876              psh     T3, T2
  00020200  50D5              pshboth XAR5
  00020202  50E5              pshboth XAR6
  00020204  50F5              pshboth XAR7
  00020206  EC01DE            amar    *AR0, XAR5
  00020209  4EFC              aadd    #-4, SP
  0002020B  EC21FE            amar    *AR1, XAR7
  0002020E  EC41EE            amar    *AR2, XAR6
  00020211  8AE289A6          mov     *AR7, AR1
  00020215  C502              mov     T1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00020217  EB04B5            mov     XAR3, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002021A  2347              || mov T0, T3
  0002021C  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002021E  2368              || mov T2, AR0
  00020220  6C024585          call    sub_24585  ; XREF OUT: 0x00024585:sub_24585
  00020224  040431            bcc     loc_20258, T0 == #0  ; XREF OUT: 0x00020258:loc_20258
  00020227  A502              mov     IFR0, T1  ; XREF OUT: 0x00000002:MMR_IFR0
  00020229  76900088          mov     #-7000h, AR0
  0002022D  2274              mov     T3, T0
  0002022F  3D59              || mov #5, AR1
  00020231  6C024585          call    sub_24585  ; XREF OUT: 0x00024585:sub_24585
  00020235  040420            bcc     loc_20258, T0 == #0  ; XREF OUT: 0x00020258:loc_20258
  00020238  2260              mov     T2, AC0
  0002023A  10450F            sfts    AC0, #15, AC1
  0002023D  101500            sfts    AC1, #0, AC0
  00020240  100820            exp     AC0, T2
  00020243  2270              mov     T3, AC0
  00020245  10050F            sfts    AC0, #15
  00020248  108500            sfts    AC0, #0, AC2
  0002024B  102810            exp     AC2, T1
  0002024E  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00020250  5C05              sfts    AC0, T1
  00020252  2759              || sub T1, AR1
  00020254  4A28              b       loc_20280  ; XREF OUT: 0x00020280:loc_20280
  00020256  2395              || mov AR1, T1
loc_20258:
  ; XREF IN: 0x00020224(Code_Near_Jump), 0x00020235(Code_Near_Jump)
  00020258  7AE6660A          mov     #-199Ah << #16, AC0
  0002025C  100700            sftl    AC0, #0
  0002025F  5848              mpy     T2, AC0, AC1
  00020261  1A0001            or      #0, AC1, AC0
  00020264  100820            exp     AC0, T2
  00020267  7ACCCC0A          mov     #-3334h << #16, AC0
  0002026B  100700            sftl    AC0, #0
  0002026E  580C              mpy     T3, AC0
  00020270  1A0020            or      #0, AC0, AC2
  00020273  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00020275  112810            || exp AC2, T1
  00020278  2659              sub     T1, AR1
  0002027A  7C000359          sub     #3, AR1, T1
  0002027E  5D05              || sfts AC0, T1
loc_20280:
  ; XREF IN: 0x00020254(Code_Near_Jump)
  00020280  D80096            sub     T2, IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00020283  4404              mov     hi(AC0), T0
  00020285  5D59              || sfts AC1, T2
  00020287  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  0002028A  4518              || mov hi(AC1), AR0
  0002028C  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00020290  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020293  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00020295  2346              || mov T0, T2
  00020297  8CA3              mov     T2, *AR5
  00020299  06FB7FFF          || mov #7FFFh, *AR6
  0002029D  8E6386            mov     #5, *AR3
  000202A0  C905              || mov AR1, *AR7
  000202A2  4E04              aadd    #4, SP
  000202A4  50F4              popboth XAR7
  000202A6  50E4              popboth XAR6
  000202A8  50D4              popboth XAR5
  000202AA  76012C48          mov     #12Ch, T0
  000202AE  3A76              pop     T3, T2
  000202B0  4804              ret
