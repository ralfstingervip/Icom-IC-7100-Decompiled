; ============================================================================
; Function: sub_2036D
; Address:  0x0002036D - 0x00020500 (size=403 bytes, chunks=1)
; Callers (1):
;   <- 0x00020824 (sub_20500) [Code_Near_Call]
; Callees (3):
;   -> 0x00023F6F (sub_23F6F) [Code_Near_Call]
;   -> 0x000241D2 (sub_241D2) [Code_Near_Call]
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_2036D:
  ; XREF IN: 0x00020824(Code_Near_Call)
  0002036D  3876              psh     T3, T2
  0002036F  50D5              pshboth XAR5
  00020371  50E5              pshboth XAR6
  00020373  50F5              pshboth XAR7
  00020375  4EEC              aadd    #-14h, SP
  00020377  EB1495            mov     XAR1, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  0002037A  A938              mov     REA0L, AR1  ; XREF OUT: 0x00000038:dword_38
  0002037C  C920              mov     AR1, AR0  ; XREF OUT: 0x00000020:MMR_AR0
  0002037E  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00020381  C508              mov     T1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00020383  A936              mov     RSA0L, AR1  ; XREF OUT: 0x00000036
  00020385  EB1885            mov     XAR0, dbl(AC1H)  ; XREF OUT: 0x00000018:MMR_AC1H
  00020388  EB10A5            mov     XAR2, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  0002038B  CC06              mov     AR4, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002038D  ED3CFF            mov     dbl(XPC), XAR7  ; XREF OUT: 0x0000003C:dword_3C
  00020390  ED44BF            mov     dbl(T2), XAR3  ; XREF OUT: 0x00000044:MMR_T2
  00020393  C922              mov     AR1, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  00020395  ED40DF            mov     dbl(T0), XAR5  ; XREF OUT: 0x00000040:MMR_T0
  00020398  ED48EF            mov     dbl(AC2L), XAR6  ; XREF OUT: 0x00000048:MMR_AC2L
  0002039B  A74C              mov     AC2G, T3  ; XREF OUT: 0x0000004C:MMR_AC2G
  0002039D  A934              mov     BRC0, AR1  ; XREF OUT: 0x00000034:MMR_BRC0
  0002039F  A54E              mov     CDP, T1  ; XREF OUT: 0x0000004E:MMR_CDP
  000203A1  C924              mov     AR1, AR2  ; XREF OUT: 0x00000024:MMR_AR2
  000203A3  23C9              || mov AR4, AR1
  000203A5  EB1CB5            mov     XAR3, dbl(T3)  ; XREF OUT: 0x0000001C:word_1C
  000203A8  2346              || mov T0, T2
  000203AA  041923            bcc     loc_203D0, AR1 != #0  ; XREF OUT: 0x000203D0:loc_203D0
  000203AD  8AE308A5          mov     *AR7, AR0
  000203B1  8AA189A4          mov     *AR5, AR1
  000203B5  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  000203B8  6C023F6F          call    sub_23F6F  ; XREF OUT: 0x00023F6F:sub_23F6F
  000203BC  64B4              bcc     loc_203C7, T0 <= #0  ; XREF OUT: 0x000203C7:loc_203C7
  000203BE  ED1CBF            mov     dbl(T3), XAR3  ; XREF OUT: 0x0000001C:word_1C
  000203C1  80A304            mov     *AR5, *AR6
  000203C4  80E184            mov     *AR7, *AR3
loc_203C7:
  ; XREF IN: 0x000203BC(Code_Near_Jump)
  000203C7  E6A100            mov     #0, *AR5
  000203CA  E6E100            mov     #0, *AR7
  000203CD  060124            b       loc_204F4  ; XREF OUT: 0x000204F4:loc_204F4
loc_203D0:
  ; XREF IN: 0x000203AA(Code_Near_Jump)
  000203D0  5270              mov     T3, hi(AC0)
  000203D2  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  000203D8  4693              bset    SATD
  000203DA  11053B            || sfts AC0, #-5
  000203DD  3401              neg     AC0, AC1
  000203DF  90B0              mov     XAR3, AC0
  000203E1  4792              || bclr SATD
  000203E3  2410              add     AC1, AC0
  000203E5  10050E            sfts    AC0, #14
  000203E8  100500            sfts    AC0, #0
  000203EB  4763              || bset FRCT
  000203ED  5804              mpy     T1, AC0
  000203EF  1A0010            or      #0, AC0, AC1
  000203F2  101810            exp     AC1, T1
  000203F5  3FE9              || mov #-0Eh, AR1
  000203F7  EC02AE            amar    IFR0, XAR2  ; XREF OUT: 0x00000002:MMR_IFR0
  000203FA  2759              || sub T1, AR1
  000203FC  4662              bclr    FRCT
  000203FE  5D05              || sfts AC0, T1
  00020400  A508              mov     ST3_55, T1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00020402  4508              || mov hi(AC0), AR0
  00020404  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00020408  A802              mov     IFR0, AR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002040A  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002040D  2345              || mov T0, T1
  0002040F  A408              mov     ST3_55, T0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00020411  5360              || mov T2, hi(AC0)
  00020413  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00020417  2246              mov     T0, T2
  00020419  04171E            bcc     loc_2043A, T3 != #0  ; XREF OUT: 0x0002043A:loc_2043A
  0002041C  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002041E  6619              bcc     loc_2042C, AR1 != #0  ; XREF OUT: 0x0002042C:loc_2042C
  00020420  76400098          mov     #4000h, AR1
  00020424  129860            cmp     AR1 >= T2, TC1
  00020427  046432            bcc     loc_2045C, TC1  ; XREF OUT: 0x0002045C:loc_2045C
  0002042A  4A08              b       loc_20434  ; XREF OUT: 0x00020434:loc_20434
loc_2042C:
  ; XREF IN: 0x0002041E(Code_Near_Jump)
  0002042C  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002042E  04392B            bcc     loc_2045C, AR1 <= #0  ; XREF OUT: 0x0002045C:loc_2045C
  00020431  E60400            mov     #0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
loc_20434:
  ; XREF IN: 0x0002042A(Code_Near_Jump)
  00020434  76400068          mov     #4000h, T2
  00020438  4A22              b       loc_2045C  ; XREF OUT: 0x0002045C:loc_2045C
loc_2043A:
  ; XREF IN: 0x00020419(Code_Near_Jump)
  0002043A  3C19              mov     #1, AR1
  0002043C  127C90            cmp     T3 != AR1, TC1
  0002043F  04641A            bcc     loc_2045C, TC1  ; XREF OUT: 0x0002045C:loc_2045C
  00020442  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020444  6599              bcc     loc_20451, AR1 != #0  ; XREF OUT: 0x00020451:loc_20451
  00020446  76600098          mov     #6000h, AR1
  0002044A  129860            cmp     AR1 >= T2, TC1
  0002044D  66E4              bcc     loc_2045C, TC1  ; XREF OUT: 0x0002045C:loc_2045C
  0002044F  4A07              b       loc_20458  ; XREF OUT: 0x00020458:loc_20458
loc_20451:
  ; XREF IN: 0x00020444(Code_Near_Jump)
  00020451  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020453  63B9              bcc     loc_2045C, AR1 <= #0  ; XREF OUT: 0x0002045C:loc_2045C
  00020455  E60400            mov     #0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
loc_20458:
  ; XREF IN: 0x0002044F(Code_Near_Jump)
  00020458  76600068          mov     #6000h, T2
loc_2045C:
  ; XREF IN: 0x00020427(Code_Near_Jump), 0x0002042E(Code_Near_Jump), 0x00020438(Code_Near_Jump), 0x0002043F(Code_Near_Jump), 0x0002044D(Code_Near_Jump), 0x00020453(Code_Near_Jump)
  0002045C  ED10BF            mov     dbl(AC0L), XAR3  ; XREF OUT: 0x00000010:MMR_AC0L
  0002045F  A461              mov     *AR3, T0
  00020461  ED0CBF            mov     dbl(ST0), XAR3  ; XREF OUT: 0x0000000C:dword_C
  00020464  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020466  ED0CAF            mov     dbl(ST0), XAR2  ; XREF OUT: 0x0000000C:dword_C
  00020469  A561              mov     *AR3, T1
  0002046B  2368              || mov T2, AR0
  0002046D  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00020471  ED10BF            mov     dbl(AC0L), XAR3  ; XREF OUT: 0x00000010:MMR_AC0L
  00020474  C461              mov     T0, *AR3
  00020476  A524              mov     AR2, T1  ; XREF OUT: 0x00000024:MMR_AR2
  00020478  A822              mov     AR1, AR0  ; XREF OUT: 0x00000022:MMR_AR1
  0002047A  A920              mov     AR0, AR1  ; XREF OUT: 0x00000020:MMR_AR0
  0002047C  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  0002047F  A406              mov     ST1_55, T0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00020481  6C023F6F          call    sub_23F6F  ; XREF OUT: 0x00023F6F:sub_23F6F
  00020485  5260              mov     T2, hi(AC0)
  00020487  4763              || bset FRCT
  00020489  ED18BF            mov     dbl(AC1H), XAR3  ; XREF OUT: 0x00000018:MMR_AC1H
  0002048C  4693              bset    SATD
  0002048E  5900              || mpy T0, AC0
  00020490  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00020492  3300              || abs AC0
  00020494  D60479            add     ST0_55, AR1, T3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020497  1B0010            || or #0, AC0, AC1
  0002049A  101810            exp     AC1, T1
  0002049D  A461              mov     *AR3, T0
  0002049F  4792              || bclr SATD
  000204A1  2657              sub     T1, T3
  000204A3  5D05              || sfts AC0, T1
  000204A5  ED14BF            mov     dbl(AC0G), XAR3  ; XREF OUT: 0x00000014:MMR_AC0G
  000204A8  ED14AF            mov     dbl(AC0G), XAR2  ; XREF OUT: 0x00000014:MMR_AC0G
  000204AB  4406              mov     hi(AC0), T2
  000204AD  4662              bclr    FRCT
  000204AF  C704              mov     T3, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  000204B1  2379              || mov T3, AR1
  000204B3  A561              mov     *AR3, T1
  000204B5  2368              || mov T2, AR0
  000204B7  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  000204BB  ED18BF            mov     dbl(AC1H), XAR3  ; XREF OUT: 0x00000018:MMR_AC1H
  000204BE  A5A1              mov     *AR5, T1
  000204C0  EC02AE            amar    IFR0, XAR2  ; XREF OUT: 0x00000002:MMR_IFR0
  000204C3  C461              mov     T0, *AR3
  000204C5  2379              || mov T3, AR1
  000204C7  A4E1              mov     *AR7, T0
  000204C9  2368              || mov T2, AR0
  000204CB  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  000204CF  ED1CBF            mov     dbl(T3), XAR3  ; XREF OUT: 0x0000001C:word_1C
  000204D2  A5C1              mov     *AR6, T1
  000204D4  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  000204D6  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  000204D9  2347              || mov T0, T3
  000204DB  A461              mov     *AR3, T0
  000204DD  2378              || mov T3, AR0
  000204DF  6C023F6F          call    sub_23F6F  ; XREF OUT: 0x00023F6F:sub_23F6F
  000204E3  64B4              bcc     loc_204EE, T0 <= #0  ; XREF OUT: 0x000204EE:loc_204EE
  000204E5  ED1CBF            mov     dbl(T3), XAR3  ; XREF OUT: 0x0000001C:word_1C
  000204E8  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  000204EA  8C63              mov     T3, *AR3
  000204EC  07C9              || mov AR1, *AR6
loc_204EE:
  ; XREF IN: 0x000204E3(Code_Near_Jump)
  000204EE  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000204F0  8CA3              mov     AR1, *AR5
  000204F2  89C6              || mov T2, *AR7
loc_204F4:
  ; XREF IN: 0x000203CD(Code_Near_Jump)
  000204F4  4E14              aadd    #14h, SP
  000204F6  50F4              popboth XAR7
  000204F8  50E4              popboth XAR6
  000204FA  50D4              popboth XAR5
  000204FC  3A76              pop     T3, T2
  000204FE  4804              ret
