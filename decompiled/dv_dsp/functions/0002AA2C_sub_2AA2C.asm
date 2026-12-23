; ============================================================================
; Function: sub_2AA2C
; Address:  0x0002AA2C - 0x0002AB1D (size=241 bytes, chunks=1)
; Callers (5):
;   <- 0x00026A7D (sub_26A31) [Code_Near_Call]
;   <- 0x00026B12 (sub_26A31) [Code_Near_Call]
;   <- 0x000272EE (sub_27260) [Code_Near_Call]
;   <- 0x0002793C (sub_278FD) [Code_Near_Call]
;   <- 0x000279A2 (sub_278FD) [Code_Near_Call]
; ============================================================================

sub_2AA2C:
  ; XREF IN: 0x00026A7D(Code_Near_Call), 0x00026B12(Code_Near_Call), 0x000272EE(Code_Near_Call), 0x0002793C(Code_Near_Call), 0x000279A2(Code_Near_Call)
  0002AA2C  3876              psh     T3, T2
  0002AA2E  50D5              pshboth XAR5
  0002AA30  50E5              pshboth XAR6
  0002AA32  50F5              pshboth XAR7
  0002AA34  4EC4              aadd    #-3Ch, SP
  0002AA36  EC01FE            amar    *AR0, XAR7
  0002AA39  9048              mov     XSP, XAR0
  0002AA3B  B40F0000          amar    *+AR0(#0)
  0002AA3F  2256              mov     T1, T2
  0002AA41  224D              mov     T0, AR5
  0002AA43  3D29              || mov #2, AR1
  0002AA45  12D490            cmp     AR5 < AR1, TC1
  0002AA48  04643E            bcc     loc_2AA89, TC1  ; XREF OUT: 0x0002AA89:loc_2AA89
  0002AA4B  1298D0            cmp     AR1 >= AR5, TC1
  0002AA4E  046434            bcc     loc_2AA85, TC1  ; XREF OUT: 0x0002AA85:loc_2AA85
  0002AA51  3C49              mov     #4, AR1
  0002AA53  1298D0            cmp     AR1 >= AR5, TC1
  0002AA56  046428            bcc     loc_2AA81, TC1  ; XREF OUT: 0x0002AA81:loc_2AA81
  0002AA59  3C89              mov     #8, AR1
  0002AA5B  1298D0            cmp     AR1 >= AR5, TC1
  0002AA5E  04641C            bcc     loc_2AA7D, TC1  ; XREF OUT: 0x0002AA7D:loc_2AA7D
  0002AA61  76001098          mov     #10h, AR1
  0002AA65  1298D0            cmp     AR1 >= AR5, TC1
  0002AA68  67E4              bcc     loc_2AA79, TC1  ; XREF OUT: 0x0002AA79:loc_2AA79
  0002AA6A  76002098          mov     #20h, AR1
  0002AA6E  1294D0            cmp     AR1 < AR5, TC1
  0002AA71  3E5E              mov     #-5, AR6
  0002AA73  3E6E              mov     #-6, AR6
  0002AA75  9EE4              xccpart TC1
  0002AA77  4A12              b       loc_2AA8B  ; XREF OUT: 0x0002AA8B:loc_2AA8B
loc_2AA79:
  ; XREF IN: 0x0002AA68(Code_Near_Jump)
  0002AA79  4A0E              b       loc_2AA8B  ; XREF OUT: 0x0002AA8B:loc_2AA8B
  0002AA7B  3F4E              || mov #-4, AR6
loc_2AA7D:
  ; XREF IN: 0x0002AA5E(Code_Near_Jump)
  0002AA7D  4A0A              b       loc_2AA8B  ; XREF OUT: 0x0002AA8B:loc_2AA8B
  0002AA7F  3F3E              || mov #-3, AR6
loc_2AA81:
  ; XREF IN: 0x0002AA56(Code_Near_Jump)
  0002AA81  4A06              b       loc_2AA8B  ; XREF OUT: 0x0002AA8B:loc_2AA8B
  0002AA83  3F2E              || mov #-2, AR6
loc_2AA85:
  ; XREF IN: 0x0002AA4E(Code_Near_Jump)
  0002AA85  4A02              b       loc_2AA8B  ; XREF OUT: 0x0002AA8B:loc_2AA8B
  0002AA87  3F1E              || mov #-1, AR6
loc_2AA89:
  ; XREF IN: 0x0002AA48(Code_Near_Jump)
  0002AA89  3C0E              mov     #0, AR6
loc_2AA8B:
  ; XREF IN: 0x0002AA77(Code_Near_Jump), 0x0002AA79(Code_Near_Jump), 0x0002AA7D(Code_Near_Jump), 0x0002AA81(Code_Near_Jump), 0x0002AA85(Code_Near_Jump)
  0002AA8B  CE70              mov     AR6, TRN1  ; XREF OUT: 0x00000070:MMR_TRN1
  0002AA8D  ECE19E            amar    *AR7, XAR1
  0002AA90  234D              || mov T0, AR5
  0002AA92  7C0001A4          sub     #1, T0, AR2
  0002AA96  52AC              mov     AR2, CSR
  0002AA98  4800              rpt     CSR
  0002AA9A  802414            mov     *AR1+, *AR0+
  0002AA9D  22D4              mov     AR5, T0
  0002AA9F  22DA              mov     AR5, AR2
  0002AAA1  EC31BE00CAA0      amar    *(#word_19540), XAR3  ; XREF OUT: 0x00019540:word_19540
  0002AAA7  306A              min     T2, AR2
  0002AAA9  A96B              mov     *AR3(T0), AR1
  0002AAAB  043A5F            bcc     loc_2AB0D, AR2 <= #0  ; XREF OUT: 0x0002AB0D:loc_2AB0D
  0002AAAE  904E              mov     XSP, XAR6
  0002AAB0  B40F0000          amar    *+AR0(#0)
  0002AAB4  421A              sub     #1, AR2
  0002AAB6  52AE              mov     AR2, BRC0
  0002AAB8  ECE1CE            amar    *AR7, XAR4
  0002AABB  3D03              || mov #0, AC3
  0002AABD  EC31AE00C65A      amar    *(#word_18CB4), XAR2  ; XREF OUT: 0x00018CB4:word_18CB4
  0002AAC3  7C00016D          sub     #1, AR5, T2
  0002AAC7  526D              mov     T2, BRC1
  0002AAC9  46A3              bset    M40
  0002AACB  4663              bset    FRCT
  0002AACD  2297              mov     AR1, T3
  0002AACF  0E0034            rptb    loc_2AB08  ; XREF OUT: 0x0002AB08:loc_2AB08
  0002AAD2  3D05              || mov #0, T1
  0002AAD4  90EB              mov     XAR6, XAR3
  0002AAD6  11353F            || sfts AC3, #-1, AC0
  0002AAD9  7B004010          add     #40h, AC0, AC1
  0002AADD  A670              mov     TRN1, T2  ; XREF OUT: 0x00000070:MMR_TRN1
  0002AADF  4A92              rptblocal loc_2AAF5  ; XREF OUT: 0x0002AAF5:loc_2AAF5
  0002AAE1  3D00              || mov #0, AC0
  0002AAE3  EB7408            mov     AC0, dbl(BRS1)  ; XREF OUT: 0x00000074:MMR_BRS1
  0002AAE6  119539            || sfts AC1, #-7, AC2
  0002AAE9  7D01FF42          and     #1FFh, AC2, T0
  0002AAED  2531              || add AC3, AC1
  0002AAEF  865D9000          mpym    *AR2(T0), *AR3+, AC0
  0002AAF3  5C09              sfts    AC0, T2
loc_2AAF5:
  ; XREF IN: 0x0002AADF(Data_Informational)
  0002AAF5  ED7400            add     dbl(BRS1), AC0  ; XREF OUT: 0x00000074:MMR_BRS1
  0002AAF8  2666              sub     T2
  0002AAFA  100920            mant    AC0, AC0
  0002AAFD  9F90              xccpart AC0 != #0
  0002AAFF  D77066            sub     TRN1, T2  ; XREF OUT: 0x00000070:MMR_TRN1
  0002AB02  590C              || mpy T3, AC0
  0002AB04  5C09              sfts    AC0, T2
  0002AB06  4115              || add #1, T1
loc_2AB08:
  ; XREF IN: 0x0002AACF(Data_Informational)
  0002AB08  E88301            mov     rnd(hi(AC0)), *AR4+
  0002AB0B  2593              || add AR1, AC3
loc_2AB0D:
  ; XREF IN: 0x0002AAAB(Code_Near_Jump)
  0002AB0D  46A2              bclr    M40
  0002AB0F  4662              bclr    FRCT
  0002AB11  4E3C              aadd    #3Ch, SP
  0002AB13  50F4              popboth XAR7
  0002AB15  50E4              popboth XAR6
  0002AB17  50D4              popboth XAR5
  0002AB19  3A76              pop     T3, T2
  0002AB1B  4804              ret
