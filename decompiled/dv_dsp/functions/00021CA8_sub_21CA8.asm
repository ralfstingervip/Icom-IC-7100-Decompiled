; ============================================================================
; Function: sub_21CA8
; Address:  0x00021CA8 - 0x00021EC4 (size=540 bytes, chunks=1)
; Callers (1):
;   <- 0x00022099 (sub_21FE4) [Code_Near_Call]
; Callees (3):
;   -> 0x00021BC1 (sub_21BC1) [Code_Near_Call]
;   -> 0x000296D7 (sub_296D7) [Code_Near_Call]
;   -> 0x00021B63 (sub_21B63) [Code_Near_Call]
; ============================================================================

sub_21CA8:
  ; XREF IN: 0x00022099(Code_Near_Call)
  00021CA8  3876              psh     T3, T2
  00021CAA  50D5              pshboth XAR5
  00021CAC  50E5              pshboth XAR6
  00021CAE  50F5              pshboth XAR7
  00021CB0  4EF8              aadd    #-8, SP
  00021CB2  EB0495            mov     XAR1, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021CB5  23CF              || mov AR4, AR7
  00021CB7  EC01CE            amar    *AR0, XAR4
  00021CBA  EC418E            amar    *AR2, XAR0
  00021CBD  CB0C              mov     AR3, ST0  ; XREF OUT: 0x0000000C:dword_C
  00021CBF  76333398          mov     #3333h, AR1
  00021CC3  2346              || mov T0, T2
  00021CC5  C50E              mov     T1, ST1  ; XREF OUT: 0x0000000E
  00021CC7  136490            || cmp T2 < AR1, TC1
  00021CCA  EB08C5            mov     XAR4, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021CCD  65E4              bcc     loc_21CDA, TC1  ; XREF OUT: 0x00021CDA:loc_21CDA
  00021CCF  3E45              mov     #-4, T1
  00021CD1  08FEED            call    sub_21BC1  ; XREF OUT: 0x00021BC1:sub_21BC1
  00021CD4  224D              mov     T0, AR5
  00021CD6  6D5D01D3          bcc     loc_21EAD, AR5 >= #0  ; XREF OUT: 0x00021EAD:loc_21EAD
loc_21CDA:
  ; XREF IN: 0x00021CCD(Code_Near_Jump)
  00021CDA  ED048F            mov     dbl(ST0_55), XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021CDD  3C55              mov     #5, T1
  00021CDF  76004098          mov     #40h, AR1
  00021CE3  2364              || mov T2, T0
  00021CE5  6C0296D7          call    sub_296D7  ; XREF OUT: 0x000296D7:sub_296D7
  00021CE9  ED048F            mov     dbl(ST0_55), XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021CEC  100830            exp     AC0, T3
  00021CEF  5C0D              sfts    AC0, T3
  00021CF1  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00021CF4  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00021CF6  357E              || neg T3, AR6
  00021CF8  2294              mov     AR1, T0
  00021CFA  22E5              mov     AR6, T1
  00021CFC  3D5A              || mov #5, AR2
  00021CFE  2269              mov     T2, AR1
  00021D00  08FE60            call    sub_21B63  ; XREF OUT: 0x00021B63:sub_21B63
  00021D03  76199A98          mov     #199Ah, AR1
  00021D07  129860            cmp     AR1 >= T2, TC1
  00021D0A  224D              mov     T0, AR5
  00021D0C  6D64019D          bcc     loc_21EAD, TC1  ; XREF OUT: 0x00021EAD:loc_21EAD
  00021D10  ED048F            mov     dbl(ST0_55), XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021D13  3C45              mov     #4, T1
  00021D15  76004098          mov     #40h, AR1
  00021D19  2364              || mov T2, T0
  00021D1B  6C0296D7          call    sub_296D7  ; XREF OUT: 0x000296D7:sub_296D7
  00021D1F  7B0001AE          add     #1, AR6, AR2
  00021D23  100810            exp     AC0, T1
  00021D26  345B              neg     T1, AR3
  00021D28  12A4B0            cmp     AR2 < AR3, TC1
  00021D2B  5D05              || sfts AC0, T1
  00021D2D  4404              mov     hi(AC0), T0
  00021D2F  046478            bcc     loc_21DAA, TC1  ; XREF OUT: 0x00021DAA:loc_21DAA
  00021D32  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00021D34  2757              || sub T1, T3
  00021D36  7A8A600A          mov     #-75A0h << #16, AC0
  00021D3A  4505              || mov hi(AC0), T1
  00021D3C  100700            sftl    AC0, #0
  00021D3F  5291              mov     AR1, hi(AC1)
  00021D41  4317              || sub #1, T3
  00021D43  4693              bset    SATD
  00021D45  5904              || mpy T1, AC0
  00021D47  4692              bclr    SATD
  00021D49  5D0D              || sfts AC0, T3
  00021D4B  10553F            sfts    AC1, #-1
  00021D4E  121800            cmp     AC1 >= AC0, TC1
  00021D51  046456            bcc     loc_21DAA, TC1  ; XREF OUT: 0x00021DAA:loc_21DAA
  00021D54  3C39              mov     #3, AR1
  00021D56  12F490            cmp     AR7 < AR1, TC1
  00021D59  046426            bcc     loc_21D82, TC1  ; XREF OUT: 0x00021D82:loc_21D82
  00021D5C  7AE6660A          mov     #-199Ah << #16, AC0
  00021D60  A720              mov     AR0, T3  ; XREF OUT: 0x00000020:MMR_AR0
  00021D62  114700            || sftl AC0, #0, AC1
  00021D65  5260              mov     T2, hi(AC0)
  00021D67  561E              mas     T3, AC1, AC0
  00021D69  4409              mov     hi(AC0), AR1
  00021D6B  042914            bcc     loc_21D82, AR1 < #0  ; XREF OUT: 0x00021D82:loc_21D82
  00021D6E  7AE8BA0A          mov     #-1746h << #16, AC0
  00021D72  2379              || mov T3, AR1
  00021D74  100700            sftl    AC0, #0
  00021D77  5291              mov     AR1, hi(AC1)
  00021D79  5808              mpy     T2, AC0
  00021D7B  2610              sub     AC1, AC0
  00021D7D  4409              mov     hi(AC0), AR1
  00021D7F  043928            bcc     loc_21DAA, AR1 <= #0  ; XREF OUT: 0x00021DAA:loc_21DAA
loc_21D82:
  ; XREF IN: 0x00021D59(Code_Near_Jump), 0x00021D6B(Code_Near_Jump)
  00021D82  7AD99A0A          mov     #-2666h << #16, AC0
  00021D86  A71C              mov     T3, T3  ; XREF OUT: 0x0000001C:word_1C
  00021D88  114700            || sftl AC0, #0, AC1
  00021D8B  5260              mov     T2, hi(AC0)
  00021D8D  561E              mas     T3, AC1, AC0
  00021D8F  4409              mov     hi(AC0), AR1
  00021D91  6D2900F8          bcc     loc_21E8D, AR1 < #0  ; XREF OUT: 0x00021E8D:loc_21E8D
  00021D95  7ADE9C0A          mov     #-2164h << #16, AC0
  00021D99  2379              || mov T3, AR1
  00021D9B  100700            sftl    AC0, #0
  00021D9E  5291              mov     AR1, hi(AC1)
  00021DA0  5808              mpy     T2, AC0
  00021DA2  2610              sub     AC1, AC0
  00021DA4  4409              mov     hi(AC0), AR1
  00021DA6  6D4900E3          bcc     loc_21E8D, AR1 > #0  ; XREF OUT: 0x00021E8D:loc_21E8D
loc_21DAA:
  ; XREF IN: 0x00021D2F(Code_Near_Jump), 0x00021D51(Code_Near_Jump), 0x00021D7F(Code_Near_Jump)
  00021DAA  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00021DAC  7AE8BA1A          mov     #-1746h << #16, AC1
  00021DB0  5390              || mov AR1, hi(AC0)
  00021DB2  105700            sftl    AC1, #0
  00021DB5  23B9              || mov AR3, AR1
  00021DB7  10053F            sfts    AC0, #-1
  00021DBA  27E9              || sub AR6, AR1
  00021DBC  7C000179          sub     #1, AR1, T3
  00021DC0  4693              bset    SATD
  00021DC2  5950              || mpy T0, AC1
  00021DC4  1A0030            or      #0, AC0, AC3
  00021DC7  5C5D              sfts    AC1, T3
  00021DC9  123810            cmp     AC3 >= AC1, TC1
  00021DCC  6D640091          bcc     loc_21E61, TC1  ; XREF OUT: 0x00021E61:loc_21E61
  00021DD0  A922              mov     AR1, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  00021DD2  1294D0            cmp     AR1 < AR5, TC1
  00021DD5  65E4              bcc     loc_21DE2, TC1  ; XREF OUT: 0x00021DE2:loc_21DE2
  00021DD7  76199A98          mov     #199Ah, AR1
  00021DDB  AA22              mov     AR1, AR2  ; XREF OUT: 0x00000022:MMR_AR1
  00021DDD  12A890            cmp     AR2 >= AR1, TC1
  00021DE0  62E4              bcc     loc_21DE7, TC1  ; XREF OUT: 0x00021DE7:loc_21DE7
loc_21DE2:
  ; XREF IN: 0x00021DD5(Code_Near_Jump)
  00021DE2  A924              mov     AR2, AR1  ; XREF OUT: 0x00000024:MMR_AR2
  00021DE4  041960            bcc     loc_21E47, AR1 != #0  ; XREF OUT: 0x00021E47:loc_21E47
loc_21DE7:
  ; XREF IN: 0x00021DE0(Code_Near_Jump)
  00021DE7  760CCDA8          mov     #0CCDh, AR2
  00021DEB  A90C              mov     ST0, AR1  ; XREF OUT: 0x0000000C:dword_C
  00021DED  1294A0            cmp     AR1 < AR2, TC1
  00021DF0  04643C            bcc     loc_21E2F, TC1  ; XREF OUT: 0x00021E2F:loc_21E2F
  00021DF3  76266658          mov     #2666h, T1
  00021DF7  B10C              mov     ST0 << #16, AC1  ; XREF OUT: 0x0000000C:dword_C
  00021DF9  4792              || bclr SATD
  00021DFB  7A599A0A          mov     #599Ah << #16, AC0
  00021DFF  5616              mas     T1, AC1, AC0
  00021E01  4763              || bset FRCT
  00021E03  5241              mov     T0, hi(AC1)
  00021E05  D30000            mpym    IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00021E08  4793              || bset SATD
  00021E0A  5C5D              sfts    AC1, T3
  00021E0C  120810            cmp     AC0 >= AC1, TC1
  00021E0F  04644F            bcc     loc_21E61, TC1  ; XREF OUT: 0x00021E61:loc_21E61
  00021E12  A90E              mov     ST1, AR1  ; XREF OUT: 0x0000000E
  00021E14  5260              mov     T2, hi(AC0)
  00021E16  5291              mov     AR1, hi(AC1)
  00021E18  1A0020            or      #0, AC0, AC2
  00021E1B  2612              sub     AC1, AC2
  00021E1D  3222              abs     AC2
  00021E1F  10053F            sfts    AC0, #-1
  00021E22  2610              sub     AC1, AC0
  00021E24  3200              abs     AC0
  00021E26  120820            cmp     AC0 >= AC2, TC1
  00021E29  046435            bcc     loc_21E61, TC1  ; XREF OUT: 0x00021E61:loc_21E61
  00021E2C  06005E            b       loc_21E8D  ; XREF OUT: 0x00021E8D:loc_21E8D
loc_21E2F:
  ; XREF IN: 0x00021DF0(Code_Near_Jump)
  00021E2F  7AB6DC1A          mov     #-4924h << #16, AC1
  00021E33  105700            sftl    AC1, #0
  00021E36  4792              || bclr SATD
  00021E38  4693              bset    SATD
  00021E3A  5950              || mpy T0, AC1
  00021E3C  5C5D              sfts    AC1, T3
  00021E3E  120810            cmp     AC0 >= AC1, TC1
  00021E41  04641D            bcc     loc_21E61, TC1  ; XREF OUT: 0x00021E61:loc_21E61
  00021E44  060046            b       loc_21E8D  ; XREF OUT: 0x00021E8D:loc_21E8D
loc_21E47:
  ; XREF IN: 0x00021DE4(Code_Near_Jump)
  00021E47  A91E              mov     TRN0, AR1  ; XREF OUT: 0x0000001E:MMR_TRN0
  00021E49  5260              mov     T2, hi(AC0)
  00021E4B  5291              mov     AR1, hi(AC1)
  00021E4D  1A0020            or      #0, AC0, AC2
  00021E50  2612              sub     AC1, AC2
  00021E52  3222              abs     AC2
  00021E54  10053F            sfts    AC0, #-1
  00021E57  2610              sub     AC1, AC0
  00021E59  3200              abs     AC0
  00021E5B  120420            cmp     AC0 < AC2, TC1
  00021E5E  04642C            bcc     loc_21E8D, TC1  ; XREF OUT: 0x00021E8D:loc_21E8D
loc_21E61:
  ; XREF IN: 0x00021DCC(Code_Near_Jump), 0x00021E0F(Code_Near_Jump), 0x00021E29(Code_Near_Jump), 0x00021E41(Code_Near_Jump)
  00021E61  3C39              mov     #3, AR1
  00021E63  12F490            cmp     AR7 < AR1, TC1
  00021E66  046444            bcc     loc_21EAD, TC1  ; XREF OUT: 0x00021EAD:loc_21EAD
  00021E69  5240              mov     T0, hi(AC0)
  00021E6B  5C0D              sfts    AC0, T3
  00021E6D  120430            cmp     AC0 < AC3, TC1
  00021E70  04643A            bcc     loc_21EAD, TC1  ; XREF OUT: 0x00021EAD:loc_21EAD
  00021E73  A91E              mov     TRN0, AR1  ; XREF OUT: 0x0000001E:MMR_TRN0
  00021E75  5261              mov     T2, hi(AC1)
  00021E77  5292              mov     AR1, hi(AC2)
  00021E79  1A0001            or      #0, AC1, AC0
  00021E7C  2620              sub     AC2, AC0
  00021E7E  3200              abs     AC0
  00021E80  10553F            sfts    AC1, #-1
  00021E83  2621              sub     AC2, AC1
  00021E85  3211              abs     AC1
  00021E87  121800            cmp     AC1 >= AC0, TC1
  00021E8A  046420            bcc     loc_21EAD, TC1  ; XREF OUT: 0x00021EAD:loc_21EAD
loc_21E8D:
  ; XREF IN: 0x00021D91(Code_Near_Jump), 0x00021DA6(Code_Near_Jump), 0x00021E2C(Code_Near_Jump), 0x00021E44(Code_Near_Jump), 0x00021E5E(Code_Near_Jump)
  00021E8D  ED048F            mov     dbl(ST0_55), XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00021E90  4662              bclr    FRCT
  00021E92  4692              bclr    SATD
  00021E94  22B5              mov     AR3, T1
  00021E96  2269              mov     T2, AR1
  00021E98  3D4A              || mov #4, AR2
  00021E9A  08FCC6            call    sub_21B63  ; XREF OUT: 0x00021B63:sub_21B63
  00021E9D  ED08BF            mov     dbl(ST3_55), XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021EA0  5260              mov     T2, hi(AC0)
  00021EA2  10053F            sfts    AC0, #-1
  00021EA5  C461              mov     T0, *AR3
  00021EA7  550B              || round AC0
  00021EA9  4A05              b       loc_21EB2  ; XREF OUT: 0x00021EB2:loc_21EB2
  00021EAB  4506              || mov hi(AC0), T2
loc_21EAD:
  ; XREF IN: 0x00021CD6(Code_Near_Jump), 0x00021D0C(Code_Near_Jump), 0x00021E66(Code_Near_Jump), 0x00021E70(Code_Near_Jump), 0x00021E8A(Code_Near_Jump)
  00021EAD  ED08BF            mov     dbl(ST3_55), XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021EB0  CD61              mov     AR5, *AR3
loc_21EB2:
  ; XREF IN: 0x00021EA9(Code_Near_Jump)
  00021EB2  4662              bclr    FRCT
  00021EB4  4692              bclr    SATD
  00021EB6  2264              mov     T2, T0
  00021EB8  4E08              aadd    #8, SP
  00021EBA  50F4              popboth XAR7
  00021EBC  50E4              popboth XAR6
  00021EBE  50D4              popboth XAR5
  00021EC0  3A76              pop     T3, T2
  00021EC2  4804              ret
