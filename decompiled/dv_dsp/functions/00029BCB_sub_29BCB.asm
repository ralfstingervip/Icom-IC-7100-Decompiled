; ============================================================================
; Function: sub_29BCB
; Address:  0x00029BCB - 0x00029D0C (size=321 bytes, chunks=1)
; Callers (1):
;   <- 0x00029D23 (sub_29D0C) [Code_Near_Call]
; Callees (6):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x000277D8 (sub_277D8) [Code_Near_Call]
;   -> 0x000277BF (sub_277BF) [Code_Near_Call]
;   -> 0x0002931F (sub_2931F) [Code_Near_Call]
;   -> 0x0002B5E8 (sub_2B5E8) [Code_Near_Call]
;   -> 0x00027841 (sub_27841) [Code_Near_Call]
; ============================================================================

sub_29BCB:
  ; XREF IN: 0x00029D23(Code_Near_Call)
  00029BCB  3876              psh     T3, T2
  00029BCD  50D5              pshboth XAR5
  00029BCF  50E5              pshboth XAR6
  00029BD1  50F5              pshboth XAR7
  00029BD3  4EEA              aadd    #-16h, SP
  00029BD5  EC01DE            amar    *AR0, XAR5
  00029BD8  EB24A5            mov     XAR2, dbl(AR2)  ; XREF OUT: 0x00000024:MMR_AR2
  00029BDB  C520              mov     T1, AR0  ; XREF OUT: 0x00000020:MMR_AR0
  00029BDD  C422              mov     T0, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  00029BDF  EB1CB5            mov     XAR3, dbl(T3)  ; XREF OUT: 0x0000001C:word_1C
  00029BE2  EC21FE            amar    *AR1, XAR7
  00029BE5  ED248F            mov     dbl(AR2), XAR0  ; XREF OUT: 0x00000024:MMR_AR2
  00029BE8  A522              mov     AR1, T1  ; XREF OUT: 0x00000022:MMR_AR1
  00029BEA  3D04              || mov #0, T0
  00029BEC  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00029BF0  ECA19E            amar    *AR5, XAR1
  00029BF3  A422              mov     AR1, T0  ; XREF OUT: 0x00000022:MMR_AR1
  00029BF5  766666A8          mov     #6666h, AR2
  00029BF9  8AB3              mov     *AR5(short(#1)), T1
  00029BFB  951C0A            || aadd #0Ah, AR1
  00029BFE  ECE18E            amar    *AR7, XAR0
  00029C01  6C0277D8          call    sub_277D8  ; XREF OUT: 0x000277D8:sub_277D8
  00029C05  A422              mov     AR1, T0  ; XREF OUT: 0x00000022:MMR_AR1
  00029C07  EC148E            amar    AC0G, XAR0  ; XREF OUT: 0x00000014:MMR_AC0G
  00029C0A  6C0277BF          call    sub_277BF  ; XREF OUT: 0x000277BF:sub_277BF
  00029C0E  EC31FE00CB9F      amar    *(#word_1973E), XAR7  ; XREF OUT: 0x0001973E:word_1973E
  00029C14  E60400            mov     #0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029C17  ED1C9F            mov     dbl(T3), XAR1  ; XREF OUT: 0x0000001C:word_1C
  00029C1A  EC31DE00B7D8      amar    *(#word_16FB0), XAR5  ; XREF OUT: 0x00016FB0:word_16FB0
  00029C20  EB0095            mov     XAR1, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00029C23  EC068E            amar    ST1_55, XAR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00029C26  A5F3              mov     *AR7(short(#1)), T1
  00029C28  3D34              || mov #3, T0
  00029C2A  ECA1CE            amar    *AR5, XAR4
  00029C2D  3D9A              || mov #9, AR2
  00029C2F  B483              amar    *AR4+
  00029C31  3D3B              || mov #3, AR3
  00029C33  EC319E00B7FA      amar    *(#word_16FF4), XAR1  ; XREF OUT: 0x00016FF4:word_16FF4
  00029C39  6C02931F          call    sub_2931F  ; XREF OUT: 0x0002931F:sub_2931F
  00029C3D  ED1C9F            mov     dbl(T3), XAR1  ; XREF OUT: 0x0000001C:word_1C
  00029C40  8E00DB149504      mov     XAR1, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00029C46  A5F5              mov     *AR7(short(#2)), T1
  00029C48  3D7A              || mov #7, AR2
  00029C4A  EC0C8E            amar    ST0, XAR0  ; XREF OUT: 0x0000000C:dword_C
  00029C4D  3D44              || mov #4, T0
  00029C4F  ECA1CE            amar    *AR5, XAR4
  00029C52  3D4B              || mov #4, AR3
  00029C54  EC319E00BDFA      amar    *(#word_17BF4), XAR1  ; XREF OUT: 0x00017BF4:word_17BF4
  00029C5A  6C02931F          call    sub_2931F  ; XREF OUT: 0x0002931F:sub_2931F
  00029C5E  3C09              mov     #0, AR1
  00029C60  ED24DF            mov     dbl(AR2), XAR5  ; XREF OUT: 0x00000024:MMR_AR2
  00029C63  8C28F91403        mov     AR1, AR4  ; XREF OUT: 0x00000028:MMR_AR4
  00029C68  EC14EE            amar    AC0G, XAR6  ; XREF OUT: 0x00000014:MMR_AC0G
loc_29C6B:
  ; XREF IN: 0x00029CE8(Code_Near_Jump)
  00029C6B  A7C3              mov     *AR6+, T3
  00029C6D  7C000247          sub     #2, T3, T0
  00029C71  A6E3              mov     *AR7+, T2
  00029C73  043443            bcc     loc_29CB9, T0 <= #0  ; XREF OUT: 0x00029CB9:loc_29CB9
  00029C76  F9280208          mov     AR4 << #2, AC0  ; XREF OUT: 0x00000028:MMR_AR4
  00029C7A  2209              mov     AC0, AR1
  00029C7C  EC31CE00B7E0      amar    *(#word_16FC0), XAR4  ; XREF OUT: 0x00016FC0:word_16FC0
  00029C82  3C4A              mov     #4, AR2
  00029C84  8A28C91890        mov     AR4, AR1  ; XREF OUT: 0x00000028:MMR_AR4
  00029C89  ECA18E            amar    *AR5, XAR0
  00029C8C  3D4B              || mov #4, AR3
  00029C8E  2290              mov     AR1, AC0
  00029C90  13A840            || cmp AR2 >= T0, TC1
  00029C93  ED1CAF            mov     dbl(T3), XAR2  ; XREF OUT: 0x0000001C:word_1C
  00029C96  140284            aadd    #2, AR0
  00029C99  114506            || sfts AC0, #6, AC1
  00029C9C  3C44              mov     #4, T0
  00029C9E  9EF4              xccpart !TC1
  00029CA0  7A00000A          mov     #0 << #16, AC0
  00029CA4  7EBFFA00          or      #0BFFAh, AC0, AC0
  00029CA8  2365              || mov T2, T1
  00029CAA  EB00A5            mov     XAR2, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00029CAD  2510              || add AC1, AC0
  00029CAF  9009              mov     AC0, XAR1
  00029CB1  3D4A              || mov #4, AR2
  00029CB3  6C02931F          call    sub_2931F  ; XREF OUT: 0x0002931F:sub_2931F
  00029CB7  4A21              b       loc_29CDA  ; XREF OUT: 0x00029CDA:loc_29CDA
loc_29CB9:
  ; XREF IN: 0x00029C73(Code_Near_Jump)
  00029CB9  76001098          mov     #10h, AR1
  00029CBD  129860            cmp     AR1 >= T2, TC1
  00029CC0  67E4              bcc     loc_29CD1, TC1  ; XREF OUT: 0x00029CD1:loc_29CD1
  00029CC2  ED1C8F            mov     dbl(T3), XAR0  ; XREF OUT: 0x0000001C:word_1C
  00029CC5  76001048          mov     #10h, T0
  00029CC9  6C02B5E8          call    sub_2B5E8  ; XREF OUT: 0x0002B5E8:sub_2B5E8
  00029CCD  7C001066          sub     #10h, T2
loc_29CD1:
  ; XREF IN: 0x00029CC0(Code_Near_Jump)
  00029CD1  ED1C8F            mov     dbl(T3), XAR0  ; XREF OUT: 0x0000001C:word_1C
  00029CD4  2264              mov     T2, T0
  00029CD6  6C02B5E8          call    sub_2B5E8  ; XREF OUT: 0x0002B5E8:sub_2B5E8
loc_29CDA:
  ; XREF IN: 0x00029CB7(Code_Near_Jump)
  00029CDA  F7280001          add     #1, AR4  ; XREF OUT: 0x00000028:MMR_AR4
  00029CDE  A928              mov     AR4, AR1  ; XREF OUT: 0x00000028:MMR_AR4
  00029CE0  3D4A              || mov #4, AR2
  00029CE2  1294A0            cmp     AR1 < AR2, TC1
  00029CE5  1470D0            aadd    T3, AR5
  00029CE8  6D64FF7F          bcc     loc_29C6B, TC1  ; XREF OUT: 0x00029C6B:loc_29C6B
  00029CEC  ED248F            mov     dbl(AR2), XAR0  ; XREF OUT: 0x00000024:MMR_AR2
  00029CEF  A422              mov     AR1, T0  ; XREF OUT: 0x00000022:MMR_AR1
  00029CF1  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029CF4  ED24AF            mov     dbl(AR2), XAR2  ; XREF OUT: 0x00000024:MMR_AR2
  00029CF7  EC14BE            amar    AC0G, XAR3  ; XREF OUT: 0x00000014:MMR_AC0G
  00029CFA  A520              mov     AR0, T1  ; XREF OUT: 0x00000020:MMR_AR0
  00029CFC  6C027841          call    sub_27841  ; XREF OUT: 0x00027841:sub_27841
  00029D00  4E16              aadd    #16h, SP
  00029D02  50F4              popboth XAR7
  00029D04  50E4              popboth XAR6
  00029D06  50D4              popboth XAR5
  00029D08  3A76              pop     T3, T2
  00029D0A  4804              ret
