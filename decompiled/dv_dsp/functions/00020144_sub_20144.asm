; ============================================================================
; Function: sub_20144
; Address:  0x00020144 - 0x000201FE (size=186 bytes, chunks=1)
; Callers (1):
;   <- 0x0002070F (sub_20500) [Code_Near_Call]
; Callees (3):
;   -> 0x00023F6F (sub_23F6F) [Code_Near_Call]
;   -> 0x000241D2 (sub_241D2) [Code_Near_Call]
;   -> 0x00024585 (sub_24585) [Code_Near_Call]
; ============================================================================

sub_20144:
  ; XREF IN: 0x0002070F(Code_Near_Call)
  00020144  3876              psh     T3, T2
  00020146  50D5              pshboth XAR5
  00020148  50E5              pshboth XAR6
  0002014A  50F5              pshboth XAR7
  0002014C  EC01DE            amar    *AR0, XAR5
  0002014F  4EFA              aadd    #-6, SP
  00020151  EC21FE            amar    *AR1, XAR7
  00020154  CA08              mov     AR2, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00020156  76400048          mov     #4000h, T0
  0002015A  2347              || mov T0, T3
  0002015C  8AE289A6          mov     *AR7, AR1
  00020160  CB06              mov     AR3, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00020162  235E              || mov T1, AR6
  00020164  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00020167  3D25              || mov #2, T1
  00020169  C904              mov     AR1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002016B  2368              || mov T2, AR0
  0002016D  6C023F6F          call    sub_23F6F  ; XREF OUT: 0x00023F6F:sub_23F6F
  00020171  C40A              mov     T0, @MMR_ST3_55+2  ; XREF OUT: 0x0000000A
  00020173  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020175  EC02AE            amar    IFR0, XAR2  ; XREF OUT: 0x00000002:MMR_IFR0
  00020178  3D75              || mov #7, T1
  0002017A  A406              mov     ST1_55, T0  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002017C  2368              || mov T2, AR0
  0002017E  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00020182  C406              mov     T0, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00020184  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00020186  23E5              || mov AR6, T1
  00020188  A80A              mov     @MMR_ST3_55+2, AR0  ; XREF OUT: 0x0000000A
  0002018A  2374              || mov T3, T0
  0002018C  6C024585          call    sub_24585  ; XREF OUT: 0x00024585:sub_24585
  00020190  04144F            bcc     loc_201E2, T0 != #0  ; XREF OUT: 0x000201E2:loc_201E2
  00020193  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00020195  23E5              || mov AR6, T1
  00020197  A806              mov     ST1_55, AR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00020199  2374              || mov T3, T0
  0002019B  6C024585          call    sub_24585  ; XREF OUT: 0x00024585:sub_24585
  0002019F  040444            bcc     loc_201E6, T0 == #0  ; XREF OUT: 0x000201E6:loc_201E6
  000201A2  7AE6660A          mov     #-199Ah << #16, AC0
  000201A6  100700            sftl    AC0, #0
  000201A9  5808              mpy     T2, AC0
  000201AB  1A0010            or      #0, AC0, AC1
  000201AE  101810            exp     AC1, T1
  000201B1  7ACCCC1A          mov     #-3334h << #16, AC1
  000201B5  105700            sftl    AC1, #0
  000201B8  585C              mpy     T3, AC1
  000201BA  D80495            sub     T1, ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000201BD  1B0021            || or #0, AC1, AC2
  000201C0  102820            exp     AC2, T2
  000201C3  266E              sub     T2, AR6
  000201C5  2295              mov     AR1, T1
  000201C7  5D05              || sfts AC0, T1
  000201C9  EC04AE            amar    ST0_55, XAR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  000201CC  433E              || sub #3, AR6
  000201CE  4404              mov     hi(AC0), T0
  000201D0  5D59              || sfts AC1, T2
  000201D2  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000201D4  4518              || mov hi(AC1), AR0
  000201D6  CE02              mov     AR6, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  000201D8  23E9              || mov AR6, AR1
  000201DA  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  000201DE  4A04              b       loc_201E6  ; XREF OUT: 0x000201E6:loc_201E6
  000201E0  2346              || mov T0, T2
loc_201E2:
  ; XREF IN: 0x00020190(Code_Near_Jump)
  000201E2  CE04              mov     AR6, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  000201E4  2376              || mov T3, T2
loc_201E6:
  ; XREF IN: 0x0002019F(Code_Near_Jump), 0x000201DE(Code_Near_Jump)
  000201E6  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000201E8  8CE2              mov     AR1, *AR7
  000201EA  89C6              || mov T2, *AR5
  000201EC  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  000201EE  4E06              aadd    #6, SP
  000201F0  50F4              popboth XAR7
  000201F2  50E4              popboth XAR6
  000201F4  7C000149          sub     #1, AR1, T0
  000201F8  50D4              popboth XAR5
  000201FA  3A76              pop     T3, T2
  000201FC  4804              ret
