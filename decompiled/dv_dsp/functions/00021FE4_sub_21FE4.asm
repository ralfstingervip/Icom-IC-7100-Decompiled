; ============================================================================
; Function: sub_21FE4
; Address:  0x00021FE4 - 0x0002211F (size=315 bytes, chunks=1)
; Callers (1):
;   <- 0x00023D43 (sub_23CEF) [Code_Near_Call]
; Callees (3):
;   -> 0x00021A7C (sub_21A7C) [Code_Near_Call]
;   -> 0x00021CA8 (sub_21CA8) [Code_Near_Call]
;   -> 0x00021EC4 (sub_21EC4) [Code_Near_Call]
; ============================================================================

sub_21FE4:
  ; XREF IN: 0x00023D43(Code_Near_Call)
  00021FE4  5066              psh     T2
  00021FE6  50D5              pshboth XAR5
  00021FE8  50E5              pshboth XAR6
  00021FEA  50F5              pshboth XAR7
  00021FEC  4EF7              aadd    #-9, SP
  00021FEE  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00021FF1  EC21DE            amar    *AR1, XAR5
  00021FF4  EC41EE            amar    *AR2, XAR6
  00021FF7  EC01FE            amar    *AR0, XAR7
  00021FFA  170029            || mov #2, BRC0
  00021FFD  ECA1BE            amar    *AR5, XAR3
  00022000  2346              || mov T0, T2
  00022002  1402B4            aadd    #2, AR3
  00022005  4B88              || rptblocal loc_2200F  ; XREF OUT: 0x0002200F:loc_2200F
  00022007  A961              mov     *AR3, AR1
  00022009  C975              mov     AR1, *(AR3-T1)
  0002200B  A97B              mov     -AR3, AR1
  0002200D  C97F              mov     AR1, *(AR3-T0B)
loc_2200F:
  ; XREF IN: 0x00022005(Data_Informational)
  0002200F  B465              amar    *AR3-
  00022011  E6FD00            mov     #0, *(AR7+T0B)
  00022014  9E86              xccpart T2 == #0
  00022016  AAFD              mov     *(AR7+T0B), AR2
  00022018  3D39              || mov #3, AR1
  0002201A  12A490            cmp     AR2 < AR1, TC1
  0002201D  3C44              mov     #4, T0
  0002201F  04642D            bcc     loc_2204F, TC1  ; XREF OUT: 0x0002204F:loc_2204F
  00022022  762400A8          mov     #2400h, AR2
  00022026  A9F5              mov     *(AR7-T1), AR1
  00022028  1294A0            cmp     AR1 < AR2, TC1
  0002202B  6664              bcc     loc_22039, TC1  ; XREF OUT: 0x00022039:loc_22039
  0002202D  762400B8          mov     #2400h, AR3
  00022031  AAB5              mov     *(AR5-T1), AR2
  00022033  12A8B0            cmp     AR2 >= AR3, TC1
  00022036  046414            bcc     loc_2204D, TC1  ; XREF OUT: 0x0002204D:loc_2204D
loc_22039:
  ; XREF IN: 0x0002202B(Code_Near_Jump)
  00022039  762000A8          mov     #2000h, AR2
  0002203D  1294A0            cmp     AR1 < AR2, TC1
  00022040  66E4              bcc     loc_2204F, TC1  ; XREF OUT: 0x0002204F:loc_2204F
  00022042  A9B5              mov     *(AR5-T1), AR1
  00022044  1294A0            cmp     AR1 < AR2, TC1
  00022047  3C54              mov     #5, T0
  00022049  9EF4              xccpart !TC1
  0002204B  4A02              b       loc_2204F  ; XREF OUT: 0x0002204F:loc_2204F
loc_2204D:
  ; XREF IN: 0x00022036(Code_Near_Jump)
  0002204D  3C64              mov     #6, T0
loc_2204F:
  ; XREF IN: 0x0002201F(Code_Near_Jump), 0x00022040(Code_Near_Jump), 0x0002204B(Code_Near_Jump)
  0002204F  ECC18E            amar    *AR6, XAR0
  00022052  76002058          mov     #20h, T1
  00022056  08FA23            call    sub_21A7C  ; XREF OUT: 0x00021A7C:sub_21A7C
  00022059  767C0098          mov     #7C00h, AR1
  0002205D  ACFD              mov     *(AR7+T0B), AR4
  0002205F  129440            cmp     AR1 < T0, TC1
  00022062  760CCD98          mov     #0CCDh, AR1
  00022066  9EF4              xccpart !TC1
  00022068  2E94              max     AR1, T0
  0002206A  9EF4              xccpart !TC1
  0002206C  ECAD8E0005        amar    *AR5(#5), XAR0
  00022071  A9F5              mov     *(AR7-T1), AR1
  00022073  A5F9              mov     +AR7, T1
  00022075  229A              mov     AR1, AR2
  00022077  9EBC              xccpart AR4 <= #0
  00022079  ABB5              mov     *(AR5-T1), AR3
  0002207B  22BA              mov     AR3, AR2
  0002207D  9ECC              xccpart AR4 > #0
  0002207F  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00022081  767C0048          mov     #7C00h, T0
  00022085  9EE4              xccpart TC1
  00022087  CA02              mov     AR2, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00022089  A9BF              mov     *(AR5-T0B), AR1
  0002208B  CB04              mov     AR3, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002208D  C906              mov     AR1, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002208F  C608              mov     T2, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00022091  ABFB              mov     -AR7, AR3
  00022093  ED0CAF            mov     dbl(ST0), XAR2  ; XREF OUT: 0x0000000C:dword_C
  00022096  ECC19E            amar    *AR6, XAR1
  00022099  08FC0C            call    sub_21CA8  ; XREF OUT: 0x00021CA8:sub_21CA8
  0002209C  A5BB              mov     -AR5, T1
  0002209E  A9B5              mov     *(AR5-T1), AR1
  000220A0  AABF              mov     *(AR5-T0B), AR2
  000220A2  ECE18E            amar    *AR7, XAR0
  000220A5  C4AD0000          mov     T0, *AR5(#0)
  000220A9  08FE18            call    sub_21EC4  ; XREF OUT: 0x00021EC4:sub_21EC4
  000220AC  ABBB              mov     -AR5, AR3
  000220AE  76333498          mov     #3334h, AR1
  000220B2  12B490            cmp     AR3 < AR1, TC1
  000220B5  6664              bcc     loc_220C3, TC1  ; XREF OUT: 0x000220C3:loc_220C3
  000220B7  763333A8          mov     #3333h, AR2
  000220BB  A9BF              mov     *(AR5-T0B), AR1
  000220BD  1294A0            cmp     AR1 < AR2, TC1
  000220C0  046444            bcc     loc_22107, TC1  ; XREF OUT: 0x00022107:loc_22107
loc_220C3:
  ; XREF IN: 0x000220B5(Code_Near_Jump)
  000220C3  763334A8          mov     #3334h, AR2
  000220C7  A9BF              mov     *(AR5-T0B), AR1
  000220C9  1294A0            cmp     AR1 < AR2, TC1
  000220CC  6564              bcc     loc_220D8, TC1  ; XREF OUT: 0x000220D8:loc_220D8
  000220CE  763333A8          mov     #3333h, AR2
  000220D2  12B4A0            cmp     AR3 < AR2, TC1
  000220D5  046427            bcc     loc_220FF, TC1  ; XREF OUT: 0x000220FF:loc_220FF
loc_220D8:
  ; XREF IN: 0x000220CC(Code_Near_Jump)
  000220D8  76199AA8          mov     #199Ah, AR2
  000220DC  12A890            cmp     AR2 >= AR1, TC1
  000220DF  6464              bcc     loc_220E9, TC1  ; XREF OUT: 0x000220E9:loc_220E9
  000220E1  4449              sfts    AR1, #-1
  000220E3  12B490            cmp     AR3 < AR1, TC1
  000220E6  046416            bcc     loc_220FF, TC1  ; XREF OUT: 0x000220FF:loc_220FF
loc_220E9:
  ; XREF IN: 0x000220DF(Code_Near_Jump)
  000220E9  A0A1              mov     *AR5, AC0
  000220EB  D6B500            add     *(AR5-T1), AC0
  000220EE  10053F            sfts    AC0, #-1
  000220F1  C0B3              mov     AC0, *(AR5+T1)
  000220F3  A0BB              mov     -AR5, AC0
  000220F5  D6BF00            add     *(AR5-T0B), AC0
  000220F8  10053F            sfts    AC0, #-1
  000220FB  C0BD              mov     AC0, *(AR5+T0B)
  000220FD  4A10              b       loc_2210F  ; XREF OUT: 0x0002210F:loc_2210F
loc_220FF:
  ; XREF IN: 0x000220D5(Code_Near_Jump), 0x000220E6(Code_Near_Jump)
  000220FF  A9A1              mov     *AR5, AR1
  00022101  C9B3              mov     AR1, *(AR5+T1)
  00022103  A9BB              mov     -AR5, AR1
  00022105  4A06              b       loc_2210D  ; XREF OUT: 0x0002210D:loc_2210D
loc_22107:
  ; XREF IN: 0x000220C0(Code_Near_Jump)
  00022107  A9B5              mov     *(AR5-T1), AR1
  00022109  C9B3              mov     AR1, *(AR5+T1)
  0002210B  A9BF              mov     *(AR5-T0B), AR1
loc_2210D:
  ; XREF IN: 0x00022105(Code_Near_Jump)
  0002210D  C9BD              mov     AR1, *(AR5+T0B)
loc_2210F:
  ; XREF IN: 0x000220FD(Code_Near_Jump)
  0002210F  A4AD0000          mov     *AR5(#0), T0
  00022113  4E09              aadd    #9, SP
  00022115  50F4              popboth XAR7
  00022117  50E4              popboth XAR6
  00022119  50D4              popboth XAR5
  0002211B  5062              pop     T2
  0002211D  4804              ret
