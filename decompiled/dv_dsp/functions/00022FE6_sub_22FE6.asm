; ============================================================================
; Function: sub_22FE6
; Address:  0x00022FE6 - 0x00023159 (size=371 bytes, chunks=1)
; Callers (1):
;   <- 0x000299E9 (sub_298B1) [Code_Near_Call]
; Callees (9):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x0002B62F (sub_2B62F) [Code_Near_Call]
;   -> 0x00022EE6 (sub_22EE6) [Code_Near_Call]
;   -> 0x0002AB5B (sub_2AB5B) [Code_Near_Call]
;   -> 0x00028560 (sub_28560) [Code_Near_Call]
;   -> 0x0002B303 (sub_2B303) [Code_Near_Call]
;   -> 0x0002B60B (sub_2B60B) [Code_Near_Call]
;   -> 0x00022F67 (sub_22F67) [Code_Near_Call]
;   -> 0x00022A1D (sub_22A1D) [Code_Near_Call]
; ============================================================================

sub_22FE6:
  ; XREF IN: 0x000299E9(Code_Near_Call)
  00022FE6  3876              psh     T3, T2
  00022FE8  50D5              pshboth XAR5
  00022FEA  50E5              pshboth XAR6
  00022FEC  76004858          mov     #48h, T1
  00022FF0  51F5              || pshboth XAR7
  00022FF2  4EC2              aadd    #-3Eh, SP
  00022FF4  EC21DE            amar    *AR1, XAR5
  00022FF7  EB6CC5            mov     XAR4, dbl(BSAC)  ; XREF OUT: 0x0000006C:MMR_BSAC
  00022FFA  EC61EE            amar    *AR3, XAR6
  00022FFD  EB7085            mov     XAR0, dbl(TRN1)  ; XREF OUT: 0x00000070:MMR_TRN1
  00023000  ED88CF            mov     dbl(RPTC), XAR4  ; XREF OUT: 0x00000088:MMR_RPTC
  00023003  E60400            mov     #0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023006  EC41FE            amar    *AR2, XAR7
  00023009  2346              || mov T0, T2
  0002300B  EB74C5            mov     XAR4, dbl(BRS1)  ; XREF OUT: 0x00000074:MMR_BRS1
  0002300E  3D04              || mov #0, T0
  00023010  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00023014  ED709F            mov     dbl(TRN1), XAR1  ; XREF OUT: 0x00000070:MMR_TRN1
  00023017  EC088E            amar    ST3_55, XAR0  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002301A  6C02B62F          call    sub_2B62F  ; XREF OUT: 0x0002B62F:sub_2B62F
  0002301E  C6E1              mov     T2, *AR7
  00023020  7600FF98          mov     #0FFh, AR1
  00023024  C6A1              mov     T2, *AR5
  00023026  C9F3              mov     AR1, *(AR7+T1)
  00023028  C9B3              mov     AR1, *(AR5+T1)
  0002302A  3D19              || mov #1, AR1
  0002302C  126C90            cmp     T2 != AR1, TC1
  0002302F  046428            bcc     loc_2305A, TC1  ; XREF OUT: 0x0002305A:loc_2305A
  00023032  EC1C9E            amar    T3, XAR1  ; XREF OUT: 0x0000001C:word_1C
  00023035  EC5CAE            amar    DP, XAR2  ; XREF OUT: 0x0000005C:word_5C
  00023038  EC3CBE            amar    XPC, XAR3  ; XREF OUT: 0x0000003C:dword_3C
  0002303B  ED74CF            mov     dbl(BRS1), XAR4  ; XREF OUT: 0x00000074:MMR_BRS1
  0002303E  ECE18E            amar    *AR7, XAR0
  00023041  3D14              || mov #1, T0
  00023043  08FEA0            call    sub_22EE6  ; XREF OUT: 0x00022EE6:sub_22EE6
  00023046  ED74CF            mov     dbl(BRS1), XAR4  ; XREF OUT: 0x00000074:MMR_BRS1
  00023049  EC0C9E            amar    ST0, XAR1  ; XREF OUT: 0x0000000C:dword_C
  0002304C  EC4CAE            amar    AC2G, XAR2  ; XREF OUT: 0x0000004C:MMR_AC2G
  0002304F  EC2CBE            amar    AR6, XAR3  ; XREF OUT: 0x0000002C:MMR_AR6
  00023052  ECA18E            amar    *AR5, XAR0
  00023055  3D04              || mov #0, T0
  00023057  08FE8C            call    sub_22EE6  ; XREF OUT: 0x00022EE6:sub_22EE6
loc_2305A:
  ; XREF IN: 0x0002302F(Code_Near_Jump)
  0002305A  ECA1BE            amar    *AR5, XAR3
  0002305D  8E70BB14B502      mov     XAR3, dbl(TRN1)  ; XREF OUT: 0x00000070:MMR_TRN1
  00023063  A4A1              mov     *AR5, T0
  00023065  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023068  ECA1BE            amar    *AR5, XAR3
  0002306B  3D75              || mov #7, T1
  0002306D  8E78BB14B506      mov     XAR3, dbl(RSA0H)  ; XREF OUT: 0x00000078:MMR_RSA0H
  00023073  ED70AF            mov     dbl(TRN1), XAR2  ; XREF OUT: 0x00000070:MMR_TRN1
  00023076  ED789F            mov     dbl(RSA0H), XAR1  ; XREF OUT: 0x00000078:MMR_RSA0H
  00023079  767674B8          mov     #7674h, AR3
  0002307D  6C02AB5B          call    sub_2AB5B  ; XREF OUT: 0x0002AB5B:sub_2AB5B
  00023081  3C29              mov     #2, AR1
  00023083  126090            cmp     T2 == AR1, TC1
  00023086  2247              mov     T0, T3
  00023088  04646A            bcc     loc_230F5, TC1  ; XREF OUT: 0x000230F5:loc_230F5
  0002308B  ECA19E            amar    *AR5, XAR1
  0002308E  ECE18E            amar    *AR7, XAR0
  00023091  E60007            mov     #7, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00023094  EDDD08            mov     dbl(*(AR6+T0B)), AC0
  00023097  EC0CAE            amar    ST0, XAR2  ; XREF OUT: 0x0000000C:dword_C
  0002309A  EC2CBE            amar    AR6, XAR3  ; XREF OUT: 0x0000002C:MMR_AR6
  0002309D  EC4CCE            amar    AC2G, XAR4  ; XREF OUT: 0x0000004C:MMR_AC2G
  000230A0  140494            aadd    #4, AR1
  000230A3  2364              || mov T2, T0
  000230A5  140484            aadd    #4, AR0
  000230A8  3D45              || mov #4, T1
  000230AA  6C028560          call    sub_28560  ; XREF OUT: 0x00028560:sub_28560
  000230AE  2246              mov     T0, T2
  000230B0  A93100C26F        mov     *(#word_184DE), AR1  ; XREF OUT: 0x000184DE:word_184DE
  000230B5  126490            cmp     T2 < AR1, TC1
  000230B8  04641B            bcc     loc_230D6, TC1  ; XREF OUT: 0x000230D6:loc_230D6
  000230BB  A93100C26F        mov     *(#word_184DE), AR1  ; XREF OUT: 0x000184DE:word_184DE
  000230C0  126090            cmp     T2 == AR1, TC1
  000230C3  6564              bcc     loc_230CF, TC1  ; XREF OUT: 0x000230CF:loc_230CF
  000230C5  D7316600C26F      sub     *(#word_184DE), T2  ; XREF OUT: 0x000184DE:word_184DE
  000230CB  6786              bcc     loc_230DC, T2 == #0  ; XREF OUT: 0x000230DC:loc_230DC
  000230CD  4A30              b       loc_230FF  ; XREF OUT: 0x000230FF:loc_230FF
loc_230CF:
  ; XREF IN: 0x000230C3(Code_Near_Jump)
  000230CF  A73100C26B        mov     *(#word_184D6), T3  ; XREF OUT: 0x000184D6:word_184D6
  000230D4  4A04              b       loc_230DA  ; XREF OUT: 0x000230DA:loc_230DA
loc_230D6:
  ; XREF IN: 0x000230B8(Code_Near_Jump)
  000230D6  7B004076          add     #40h, T2, T3
loc_230DA:
  ; XREF IN: 0x000230D4(Code_Near_Jump)
  000230DA  3C06              mov     #0, T2
loc_230DC:
  ; XREF IN: 0x000230CB(Code_Near_Jump)
  000230DC  ED789F            mov     dbl(RSA0H), XAR1  ; XREF OUT: 0x00000078:MMR_RSA0H
  000230DF  ED70AF            mov     dbl(TRN1), XAR2  ; XREF OUT: 0x00000070:MMR_TRN1
  000230E2  76767458          mov     #7674h, T1
  000230E6  237B              || mov T3, AR3
  000230E8  ECA18E            amar    *AR5, XAR0
  000230EB  3D74              || mov #7, T0
  000230ED  6C02B303          call    sub_2B303  ; XREF OUT: 0x0002B303:sub_2B303
  000230F1  C404              mov     T0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  000230F3  4A0A              b       loc_230FF  ; XREF OUT: 0x000230FF:loc_230FF
loc_230F5:
  ; XREF IN: 0x00023088(Code_Near_Jump)
  000230F5  3C00              mov     #0, AC0
  000230F7  EBF908            mov     AC0, dbl(+AR7)
  000230FA  EBB908            mov     AC0, dbl(+AR5)
  000230FD  3D06              || mov #0, T2
loc_230FF:
  ; XREF IN: 0x000230CD(Code_Near_Jump), 0x000230F3(Code_Near_Jump)
  000230FF  EC088E            amar    ST3_55, XAR0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023102  3C74              mov     #7, T0
  00023104  2375              || mov T3, T1
  00023106  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
  0002310A  2265              mov     T2, T1
  0002310C  EC088E            amar    ST3_55, XAR0  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002310F  3D44              || mov #4, T0
  00023111  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
  00023115  ED74AF            mov     dbl(BRS1), XAR2  ; XREF OUT: 0x00000074:MMR_BRS1
  00023118  ED6CBF            mov     dbl(BSAC), XAR3  ; XREF OUT: 0x0000006C:MMR_BSAC
  0002311B  ECC19E            amar    *AR6, XAR1
  0002311E  ECE18E            amar    *AR7, XAR0
  00023121  3D14              || mov #1, T0
  00023123  08FE41            call    sub_22F67  ; XREF OUT: 0x00022F67:sub_22F67
  00023126  ED74AF            mov     dbl(BRS1), XAR2  ; XREF OUT: 0x00000074:MMR_BRS1
  00023129  ED6CBF            mov     dbl(BSAC), XAR3  ; XREF OUT: 0x0000006C:MMR_BSAC
  0002312C  ECC19E            amar    *AR6, XAR1
  0002312F  ECA18E            amar    *AR5, XAR0
  00023132  3D04              || mov #0, T0
  00023134  08FE30            call    sub_22F67  ; XREF OUT: 0x00022F67:sub_22F67
  00023137  EC08BE            amar    ST3_55, XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002313A  3D04              || mov #0, T0
  0002313C  ECC19E            amar    *AR6, XAR1
  0002313F  3D0A              || mov #0, AR2
  00023141  ECA18E            amar    *AR5, XAR0
  00023144  3D05              || mov #0, T1
  00023146  08F8D4            call    sub_22A1D  ; XREF OUT: 0x00022A1D:sub_22A1D
  00023149  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002314B  C9D5              mov     AR1, *(AR6-T1)
  0002314D  4E3E              aadd    #3Eh, SP
  0002314F  50F4              popboth XAR7
  00023151  50E4              popboth XAR6
  00023153  50D4              popboth XAR5
  00023155  3A76              pop     T3, T2
  00023157  4804              ret
