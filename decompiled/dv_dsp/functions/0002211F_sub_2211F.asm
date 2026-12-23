; ============================================================================
; Function: sub_2211F
; Address:  0x0002211F - 0x000222F2 (size=467 bytes, chunks=1)
; Callers (1):
;   <- 0x00022461 (sub_223F0) [Code_Near_Call]
; ============================================================================

sub_2211F:
  ; XREF IN: 0x00022461(Code_Near_Call)
  0002211F  1600E9            mov     #0Eh, BRC0
  00022122  141A84            aadd    #1Ah, AR0
  00022125  235C              || mov T1, AR4
  00022127  141494            aadd    #14h, AR1
  0002212A  3976              || psh T3, T2
  0002212C  2247              mov     T0, T3
  0002212E  3D05              || mov #0, T1
  00022130  16003A            mov     #3, BRC1
  00022133  4A93              rptblocal loc_2214A  ; XREF OUT: 0x0002214A:loc_2214A
  00022135  51D5              || pshboth XAR5
  00022137  141894            aadd    #18h, AR1
  0002213A  EC21BE            amar    *AR1, XAR3
  0002213D  4B87              || rptblocal loc_22146  ; XREF OUT: 0x00022146:loc_22146
  0002213F  A663              mov     *AR3+, T2
  00022141  5F80              || nop_16
  00022143  125860            cmp     T1 >= T2, TC1
loc_22146:
  ; XREF IN: 0x0002213D(Data_Informational)
  00022146  2265              mov     T2, T1
  00022148  9EF4              xccpart !TC1
loc_2214A:
  ; XREF IN: 0x00022133(Data_Informational)
  0002214A  20                nop
  0002214B  1600E9            mov     #0Eh, BRC0
  0002214E  4A9F              rptblocal loc_22171  ; XREF OUT: 0x00022171:loc_22171
  00022150  3D04              || mov #0, T0
  00022152  141A84            aadd    #1Ah, AR0
  00022155  043A19            bcc     loc_22171, AR2 <= #0  ; XREF OUT: 0x00022171:loc_22171
  00022158  7C00016A          sub     #1, AR2, T2
  0002215C  526D              mov     T2, BRC1
  0002215E  EC01BE            amar    *AR0, XAR3
  00022161  1416B6            asub    #16h, AR3
  00022164  4B87              || rptblocal loc_2216D  ; XREF OUT: 0x0002216D:loc_2216D
  00022166  A663              mov     *AR3+, T2
  00022168  5F80              || nop_16
  0002216A  124860            cmp     T0 >= T2, TC1
loc_2216D:
  ; XREF IN: 0x00022164(Data_Informational)
  0002216D  2264              mov     T2, T0
  0002216F  9EF4              xccpart !TC1
loc_22171:
  ; XREF IN: 0x00022155(Code_Near_Jump), 0x0002214E(Data_Informational)
  00022171  20                nop
  00022172  B40FFE7A          amar    *+AR0(#-186h)
  00022176  6D05015A          bcc     loc_222D4, T1 == #0  ; XREF OUT: 0x000222D4:loc_222D4
  0002217A  B42FFE84          amar    *+AR1(#-17Ch)
  0002217E  6D040135          bcc     loc_222B7, T0 == #0  ; XREF OUT: 0x000222B7:loc_222B7
  00022182  227B              mov     T3, AR3
  00022184  5340              || mov T0, hi(AC0)
  00022186  100820            exp     AC0, T2
  00022189  266B              sub     T2, AR3
  0002218B  5251              mov     T1, hi(AC1)
  0002218D  A02698            mov     mmap(@AR3), AC0  ; XREF OUT: 0x00000026:MMR_AR3
  00022190  101820            exp     AC1, T2
  00022193  22CB              mov     AR4, AR3
  00022195  266B              sub     T2, AR3
  00022197  2EB0              max     AR3, AC0
  00022199  23C5              || mov AR4, T1
  0002219B  2204              mov     AC0, T0
  0002219D  2647              sub     T0, T3
  0002219F  2645              sub     T0, T1
  000221A1  2276              mov     T3, T2
  000221A3  04456D            bcc     loc_22213, T1 > #0  ; XREF OUT: 0x00022213:loc_22213
  000221A6  12C040            cmp     AR4 == T0, TC1
  000221A9  046449            bcc     loc_221F5, TC1  ; XREF OUT: 0x000221F5:loc_221F5
  000221AC  3EFB              mov     #-0Fh, AR3
  000221AE  12B450            cmp     AR3 < T1, TC1
  000221B1  046416            bcc     loc_221CA, TC1  ; XREF OUT: 0x000221CA:loc_221CA
  000221B4  1600E9            mov     #0Eh, BRC0
  000221B7  EC01CE            amar    *AR0, XAR4
  000221BA  4B88              || rptblocal loc_221C4  ; XREF OUT: 0x000221C4:loc_221C4
  000221BC  EC81BE            amar    *AR4, XAR3
  000221BF  4D03              || rpt #3
  000221C1  E66300            mov     #0, *AR3+
loc_221C4:
  ; XREF IN: 0x000221BA(Data_Informational)
  000221C4  141AC4            aadd    #1Ah, AR4
  000221C7  06006D            b       loc_22237  ; XREF OUT: 0x00022237:loc_22237
loc_221CA:
  ; XREF IN: 0x000221B1(Code_Near_Jump)
  000221CA  EC01BE            amar    *AR0, XAR3
  000221CD  1700E9            || mov #0Eh, BRC0
  000221D0  142C94            aadd    #2Ch, AR1
  000221D3  3557              || neg T1, T3
  000221D5  16003A            mov     #3, BRC1
  000221D8  4A93              rptblocal loc_221EF  ; XREF OUT: 0x000221EF:loc_221EF
  000221DA  3575              || neg T3, T1
  000221DC  EC21CE            amar    *AR1, XAR4
  000221DF  EC61DE            amar    *AR3, XAR5
  000221E2  4B86              || rptblocal loc_221EA  ; XREF OUT: 0x000221EA:loc_221EA
  000221E4  A083              mov     *AR4+, AC0
  000221E6  5F80              || nop_16
  000221E8  5C05              sfts    AC0, T1
loc_221EA:
  ; XREF IN: 0x000221E2(Data_Informational)
  000221EA  C0A3              mov     AC0, *AR5+
  000221EC  141AB4            aadd    #1Ah, AR3
loc_221EF:
  ; XREF IN: 0x000221D8(Data_Informational)
  000221EF  141894            aadd    #18h, AR1
  000221F2  060042            b       loc_22237  ; XREF OUT: 0x00022237:loc_22237
loc_221F5:
  ; XREF IN: 0x000221A9(Code_Near_Jump)
  000221F5  1600E9            mov     #0Eh, BRC0
  000221F8  142C94            aadd    #2Ch, AR1
  000221FB  EC01BE            amar    *AR0, XAR3
  000221FE  4B8E              || rptblocal loc_2220E  ; XREF OUT: 0x0002220E:loc_2220E
  00022200  EC21CE            amar    *AR1, XAR4
  00022203  EC61DE            amar    *AR3, XAR5
  00022206  4D03              || rpt #3
  00022208  808694            mov     *AR4+, *AR5+
  0002220B  141AB4            aadd    #1Ah, AR3
loc_2220E:
  ; XREF IN: 0x000221FE(Data_Informational)
  0002220E  141894            aadd    #18h, AR1
  00022211  4A24              b       loc_22237  ; XREF OUT: 0x00022237:loc_22237
loc_22213:
  ; XREF IN: 0x000221A3(Code_Near_Jump)
  00022213  1600E9            mov     #0Eh, BRC0
  00022216  142C94            aadd    #2Ch, AR1
  00022219  16003A            mov     #3, BRC1
  0002221C  EC01BE            amar    *AR0, XAR3
  0002221F  4B93              || rptblocal loc_22234  ; XREF OUT: 0x00022234:loc_22234
  00022221  EC21CE            amar    *AR1, XAR4
  00022224  EC61DE            amar    *AR3, XAR5
  00022227  4B86              || rptblocal loc_2222F  ; XREF OUT: 0x0002222F:loc_2222F
  00022229  B083              mov     *AR4+ << #16, AC0
  0002222B  5F80              || nop_16
  0002222D  5C05              sfts    AC0, T1
loc_2222F:
  ; XREF IN: 0x00022227(Data_Informational)
  0002222F  BCA3              mov     hi(AC0), *AR5+
  00022231  141AB4            aadd    #1Ah, AR3
loc_22234:
  ; XREF IN: 0x0002221F(Data_Informational)
  00022234  141894            aadd    #18h, AR1
loc_22237:
  ; XREF IN: 0x000221C7(Code_Near_Jump), 0x000221F2(Code_Near_Jump), 0x00022211(Code_Near_Jump)
  00022237  044655            bcc     loc_2228F, T2 > #0  ; XREF OUT: 0x0002228F:loc_2228F
  0002223A  3EF9              mov     #-0Fh, AR1
  0002223C  129860            cmp     AR1 >= T2, TC1
  0002223F  04642F            bcc     loc_22271, TC1  ; XREF OUT: 0x00022271:loc_22271
  00022242  6D5600A6          bcc     loc_222EC, T2 >= #0  ; XREF OUT: 0x000222EC:loc_222EC
  00022246  1600E9            mov     #0Eh, BRC0
  00022249  140484            aadd    #4, AR0
  0002224C  4A9B              rptblocal loc_2226B  ; XREF OUT: 0x0002226B:loc_2226B
  0002224E  3569              || neg T2, AR1
  00022250  043A18            bcc     loc_2226B, AR2 <= #0  ; XREF OUT: 0x0002226B:loc_2226B
  00022253  7C00015A          sub     #1, AR2, T1
  00022257  525D              mov     T1, BRC1
  00022259  EC01BE            amar    *AR0, XAR3
  0002225C  EC61CE            amar    *AR3, XAR4
  0002225F  4A86              rptblocal loc_22269  ; XREF OUT: 0x00022269:loc_22269
  00022261  3595              || neg AR1, T1
  00022263  A063              mov     *AR3+, AC0
  00022265  5F80              || nop_16
  00022267  5C05              sfts    AC0, T1
loc_22269:
  ; XREF IN: 0x0002225F(Data_Informational)
  00022269  C083              mov     AC0, *AR4+
loc_2226B:
  ; XREF IN: 0x00022250(Code_Near_Jump), 0x0002224C(Data_Informational)
  0002226B  141A84            aadd    #1Ah, AR0
  0002226E  06007B            b       loc_222EC  ; XREF OUT: 0x000222EC:loc_222EC
loc_22271:
  ; XREF IN: 0x0002223F(Code_Near_Jump)
  00022271  7C00019A          sub     #1, AR2, AR1
  00022275  529C              mov     AR1, CSR
  00022277  1600E9            mov     #0Eh, BRC0
  0002227A  140484            aadd    #4, AR0
  0002227D  4B8A              || rptblocal loc_22289  ; XREF OUT: 0x00022289:loc_22289
  0002227F  643A              bcc     loc_22289, AR2 <= #0  ; XREF OUT: 0x00022289:loc_22289
  00022281  EC01BE            amar    *AR0, XAR3
  00022284  4900              || rpt CSR
  00022286  E66300            mov     #0, *AR3+
loc_22289:
  ; XREF IN: 0x0002227F(Code_Near_Jump), 0x0002227D(Data_Informational)
  00022289  141A84            aadd    #1Ah, AR0
  0002228C  06005D            b       loc_222EC  ; XREF OUT: 0x000222EC:loc_222EC
loc_2228F:
  ; XREF IN: 0x00022237(Code_Near_Jump)
  0002228F  1600E9            mov     #0Eh, BRC0
  00022292  140484            aadd    #4, AR0
  00022295  2365              || mov T2, T1
  00022297  7C00019A          sub     #1, AR2, AR1
  0002229B  4B95              || rptblocal loc_222B2  ; XREF OUT: 0x000222B2:loc_222B2
  0002229D  043A12            bcc     loc_222B2, AR2 <= #0  ; XREF OUT: 0x000222B2:loc_222B2
  000222A0  529D              mov     AR1, BRC1
  000222A2  EC01BE            amar    *AR0, XAR3
  000222A5  EC61CE            amar    *AR3, XAR4
  000222A8  4B86              || rptblocal loc_222B0  ; XREF OUT: 0x000222B0:loc_222B0
  000222AA  B063              mov     *AR3+ << #16, AC0
  000222AC  5F80              || nop_16
  000222AE  5C05              sfts    AC0, T1
loc_222B0:
  ; XREF IN: 0x000222A8(Data_Informational)
  000222B0  BC83              mov     hi(AC0), *AR4+
loc_222B2:
  ; XREF IN: 0x0002229D(Code_Near_Jump), 0x0002229B(Data_Informational)
  000222B2  141A84            aadd    #1Ah, AR0
  000222B5  4A35              b       loc_222EC  ; XREF OUT: 0x000222EC:loc_222EC
loc_222B7:
  ; XREF IN: 0x0002217E(Code_Near_Jump)
  000222B7  1600E9            mov     #0Eh, BRC0
  000222BA  142C94            aadd    #2Ch, AR1
  000222BD  4B8E              || rptblocal loc_222CD  ; XREF OUT: 0x000222CD:loc_222CD
  000222BF  EC01AE            amar    *AR0, XAR2
  000222C2  EC21BE            amar    *AR1, XAR3
  000222C5  4D03              || rpt #3
  000222C7  806514            mov     *AR3+, *AR2+
  000222CA  141894            aadd    #18h, AR1
loc_222CD:
  ; XREF IN: 0x000222BD(Data_Informational)
  000222CD  141A84            aadd    #1Ah, AR0
  000222D0  22C7              mov     AR4, T3
  000222D2  4A16              b       loc_222EA  ; XREF OUT: 0x000222EA:loc_222EA
loc_222D4:
  ; XREF IN: 0x00022176(Code_Near_Jump)
  000222D4  1600E9            mov     #0Eh, BRC0
  000222D7  4A88              rptblocal loc_222E1  ; XREF OUT: 0x000222E1:loc_222E1
  000222D9  EC01BE            amar    *AR0, XAR3
  000222DC  4D03              || rpt #3
  000222DE  E66300            mov     #0, *AR3+
loc_222E1:
  ; XREF IN: 0x000222D7(Data_Informational)
  000222E1  141A84            aadd    #1Ah, AR0
  000222E4  6214              bcc     loc_222EA, T0 != #0  ; XREF OUT: 0x000222EA:loc_222EA
  000222E6  3C04              mov     #0, T0
  000222E8  4A02              b       loc_222EC  ; XREF OUT: 0x000222EC:loc_222EC
loc_222EA:
  ; XREF IN: 0x000222D2(Code_Near_Jump), 0x000222E4(Code_Near_Jump)
  000222EA  2274              mov     T3, T0
loc_222EC:
  ; XREF IN: 0x00022242(Code_Near_Jump), 0x0002226E(Code_Near_Jump), 0x0002228C(Code_Near_Jump), 0x000222B5(Code_Near_Jump), 0x000222E8(Code_Near_Jump)
  000222EC  50D4              popboth XAR5
  000222EE  3A76              pop     T3, T2
  000222F0  4804              ret
