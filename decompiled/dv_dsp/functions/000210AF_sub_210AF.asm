; ============================================================================
; Function: sub_210AF
; Address:  0x000210AF - 0x0002134A (size=667 bytes, chunks=1)
; Callers (1):
;   <- 0x0002186C (sub_2181A) [Code_Near_Call]
; Callees (5):
;   -> 0x00020EA3 (sub_20EA3) [Code_Near_Call]
;   -> 0x00020EEE (sub_20EEE) [Code_Near_Call]
;   -> 0x00020FDC (sub_20FDC) [Code_Near_Call]
;   -> 0x000241A1 (sub_241A1) [Code_Near_Call]
;   -> 0x0002106A (sub_2106A) [Code_Near_Call]
; ============================================================================

sub_210AF:
  ; XREF IN: 0x0002186C(Code_Near_Call)
  000210AF  3876              psh     T3, T2
  000210B1  50D5              pshboth XAR5
  000210B3  50E5              pshboth XAR6
  000210B5  EC21EE            amar    *AR1, XAR6
  000210B8  51F5              || pshboth XAR7
  000210BA  4EE0              aadd    #-20h, SP
  000210BC  EC31DE00CB3E      amar    *(#word_1967C), XAR5  ; XREF OUT: 0x0001967C:word_1967C
  000210C2  A94C              mov     AC2G, AR1  ; XREF OUT: 0x0000004C:MMR_AC2G
  000210C4  EB2C85            mov     XAR0, dbl(AR6)  ; XREF OUT: 0x0000002C:MMR_AR6
  000210C7  CB20              mov     AR3, AR0  ; XREF OUT: 0x00000020:MMR_AR0
  000210C9  C930              mov     AR1, SP  ; XREF OUT: 0x00000030:word_30
  000210CB  C522              mov     T1, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  000210CD  EB24A5            mov     XAR2, dbl(AR2)  ; XREF OUT: 0x00000024:MMR_AR2
  000210D0  C428              mov     T0, AR4  ; XREF OUT: 0x00000028:MMR_AR4
  000210D2  EC088E            amar    ST3_55, XAR0  ; XREF OUT: 0x00000008:MMR_ST3_55
  000210D5  EC189E            amar    AC1H, XAR1  ; XREF OUT: 0x00000018:MMR_AC1H
  000210D8  ECA1BE            amar    *AR5, XAR3
  000210DB  23C6              || mov AR4, T2
  000210DD  08FDC3            call    sub_20EA3  ; XREF OUT: 0x00020EA3:sub_20EA3
  000210E0  EC31FE00CB42      amar    *(#word_19684), XAR7  ; XREF OUT: 0x00019684:word_19684
  000210E6  ED24AF            mov     dbl(AR2), XAR2  ; XREF OUT: 0x00000024:MMR_AR2
  000210E9  EC1A9E            amar    AC1G, XAR1  ; XREF OUT: 0x0000001A:MMR_AC1G
  000210EC  EC0C8E            amar    ST0, XAR0  ; XREF OUT: 0x0000000C:dword_C
  000210EF  ECE1BE            amar    *AR7, XAR3
  000210F2  08FDAE            call    sub_20EA3  ; XREF OUT: 0x00020EA3:sub_20EA3
  000210F5  90F0              mov     XAR7, AC0
  000210F7  A11A              mov     AC1G, AC1  ; XREF OUT: 0x0000001A:MMR_AC1G
  000210F9  2410              add     AC1, AC0
  000210FB  900F              mov     AC0, XAR7
  000210FD  A118              mov     AC1H, AC1  ; XREF OUT: 0x00000018:MMR_AC1H
  000210FF  90D0              mov     XAR5, AC0
  00021101  2410              add     AC1, AC0
  00021103  900D              mov     AC0, XAR5
  00021105  A422              mov     AR1, T0  ; XREF OUT: 0x00000022:MMR_AR1
  00021107  ED24AF            mov     dbl(AR2), XAR2  ; XREF OUT: 0x00000024:MMR_AR2
  0002110A  EC108E            amar    AC0L, XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  0002110D  EC129E            amar    AC0H, XAR1  ; XREF OUT: 0x00000012:MMR_AC0H
  00021110  8AA385AB          mov     *AR5, T1
  00021114  08FDD7            call    sub_20EEE  ; XREF OUT: 0x00020EEE:sub_20EEE
  00021117  A11A              mov     AC1G, AC1  ; XREF OUT: 0x0000001A:MMR_AC1G
  00021119  A018              mov     AC1H, AC0  ; XREF OUT: 0x00000018:MMR_AC1H
  0002111B  101302            add     AC1 << #2, AC0
  0002111E  180F90            and     #0Fh, AC0, AR1
  00021121  7B008099          add     #80h, AR1
  00021125  C934              mov     AR1, BRC0  ; XREF OUT: 0x00000034:MMR_BRC0
  00021127  3D09              || mov #0, AR1
  00021129  C936              mov     AR1, RSA0L  ; XREF OUT: 0x00000036
  0002112B  AA28              mov     AR4, AR2  ; XREF OUT: 0x00000028:MMR_AR4
  0002112D  A934              mov     BRC0, AR1  ; XREF OUT: 0x00000034:MMR_BRC0
  0002112F  1290A0            cmp     AR1 == AR2, TC1
  00021132  C432              mov     T0, BK03  ; XREF OUT: 0x00000032:MMR_BK03
  00021134  3D07              || mov #0, T3
  00021136  04643D            bcc     loc_21176, TC1  ; XREF OUT: 0x00021176:loc_21176
  00021139  A9E1              mov     *AR7, AR1
  0002113B  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002113D  A41A              mov     AC1G, T0  ; XREF OUT: 0x0000001A:MMR_AC1G
  0002113F  EC31BE00CB3A      amar    *(#word_19674), XAR3  ; XREF OUT: 0x00019674:word_19674
  00021145  A96B              mov     *AR3(T0), AR1
  00021147  C902              mov     AR1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00021149  FB0451EC          mov     #51ECh, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002114D  A418              mov     AC1H, T0  ; XREF OUT: 0x00000018:MMR_AC1H
  0002114F  EC31AE00CB36      amar    *(#word_1966C), XAR2  ; XREF OUT: 0x0001966C:word_1966C
  00021155  A832              mov     BK03, AR0  ; XREF OUT: 0x00000032:MMR_BK03
  00021157  8A5E8CAB          mov     *AR2(T0), AR4
  0002115B  ED249F            mov     dbl(AR2), XAR1  ; XREF OUT: 0x00000024:MMR_AR2
  0002115E  A512              mov     AC0H, T1  ; XREF OUT: 0x00000012:MMR_AC0H
  00021160  AA22              mov     AR1, AR2  ; XREF OUT: 0x00000022:MMR_AR1
  00021162  A410              mov     AC0L, T0  ; XREF OUT: 0x00000010:MMR_AC0L
  00021164  08FE75            call    sub_20FDC  ; XREF OUT: 0x00020FDC:sub_20FDC
  00021167  3C19              mov     #1, AR1
  00021169  124090            cmp     T0 == AR1, TC1
  0002116C  3C09              mov     #0, AR1
  0002116E  9EF4              xccpart !TC1
  00021170  C938              mov     AR1, REA0L  ; XREF OUT: 0x00000038:dword_38
  00021172  9EF4              xccpart !TC1
  00021174  6274              bcc     loc_2117A, !TC1  ; XREF OUT: 0x0002117A:loc_2117A
loc_21176:
  ; XREF IN: 0x00021136(Code_Near_Jump)
  00021176  3C19              mov     #1, AR1
  00021178  C938              mov     AR1, REA0L  ; XREF OUT: 0x00000038:dword_38
loc_2117A:
  ; XREF IN: 0x00021174(Code_Near_Jump)
  0002117A  EC31DE00CB4A      amar    *(#word_19694), XAR5  ; XREF OUT: 0x00019694:word_19694
  00021180  EC088E            amar    ST3_55, XAR0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021183  EC1C9E            amar    T3, XAR1  ; XREF OUT: 0x0000001C:word_1C
  00021186  ED24AF            mov     dbl(AR2), XAR2  ; XREF OUT: 0x00000024:MMR_AR2
  00021189  ECA1BE            amar    *AR5, XAR3
  0002118C  08FD14            call    sub_20EA3  ; XREF OUT: 0x00020EA3:sub_20EA3
  0002118F  EC31FE00CB52      amar    *(#word_196A4), XAR7  ; XREF OUT: 0x000196A4:word_196A4
  00021195  ED24AF            mov     dbl(AR2), XAR2  ; XREF OUT: 0x00000024:MMR_AR2
  00021198  EC0C8E            amar    ST0, XAR0  ; XREF OUT: 0x0000000C:dword_C
  0002119B  EC1E9E            amar    TRN0, XAR1  ; XREF OUT: 0x0000001E:MMR_TRN0
  0002119E  ECE1BE            amar    *AR7, XAR3
  000211A1  08FCFF            call    sub_20EA3  ; XREF OUT: 0x00020EA3:sub_20EA3
  000211A4  90F0              mov     XAR7, AC0
  000211A6  A11E              mov     TRN0, AC1  ; XREF OUT: 0x0000001E:MMR_TRN0
  000211A8  2410              add     AC1, AC0
  000211AA  900F              mov     AC0, XAR7
  000211AC  A11C              mov     T3, AC1  ; XREF OUT: 0x0000001C:word_1C
  000211AE  90D0              mov     XAR5, AC0
  000211B0  2410              add     AC1, AC0
  000211B2  900D              mov     AC0, XAR5
  000211B4  A422              mov     AR1, T0  ; XREF OUT: 0x00000022:MMR_AR1
  000211B6  ED24AF            mov     dbl(AR2), XAR2  ; XREF OUT: 0x00000024:MMR_AR2
  000211B9  EC148E            amar    AC0G, XAR0  ; XREF OUT: 0x00000014:MMR_AC0G
  000211BC  EC169E            amar    AC1L, XAR1  ; XREF OUT: 0x00000016:MMR_AC1L
  000211BF  8AA385AB          mov     *AR5, T1
  000211C3  08FD28            call    sub_20EEE  ; XREF OUT: 0x00020EEE:sub_20EEE
  000211C6  A11E              mov     TRN0, AC1  ; XREF OUT: 0x0000001E:MMR_TRN0
  000211C8  A01C              mov     T3, AC0  ; XREF OUT: 0x0000001C:word_1C
  000211CA  101302            add     AC1 << #2, AC0
  000211CD  AA28              mov     AR4, AR2  ; XREF OUT: 0x00000028:MMR_AR4
  000211CF  190F90            || and #0Fh, AC0, AR1
  000211D2  7B009099          add     #90h, AR1
  000211D6  C43A              mov     T0, PMST  ; XREF OUT: 0x0000003A
  000211D8  1390A0            || cmp AR1 == AR2, TC1
  000211DB  C93C              mov     AR1, XPC  ; XREF OUT: 0x0000003C:dword_3C
  000211DD  046435            bcc     loc_21215, TC1  ; XREF OUT: 0x00021215:loc_21215
  000211E0  A9E1              mov     *AR7, AR1
  000211E2  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000211E4  A41E              mov     TRN0, T0  ; XREF OUT: 0x0000001E:MMR_TRN0
  000211E6  EC31BE00CB4E      amar    *(#word_1969C), XAR3  ; XREF OUT: 0x0001969C:word_1969C
  000211EC  A96B              mov     *AR3(T0), AR1
  000211EE  C902              mov     AR1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  000211F0  FB044189          mov     #4189h, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  000211F4  A41C              mov     T3, T0  ; XREF OUT: 0x0000001C:word_1C
  000211F6  EC31AE00CB46      amar    *(#word_1968C), XAR2  ; XREF OUT: 0x0001968C:word_1968C
  000211FC  A83A              mov     PMST, AR0  ; XREF OUT: 0x0000003A
  000211FE  8A5E8CAB          mov     *AR2(T0), AR4
  00021202  ED249F            mov     dbl(AR2), XAR1  ; XREF OUT: 0x00000024:MMR_AR2
  00021205  A516              mov     AC1L, T1  ; XREF OUT: 0x00000016:MMR_AC1L
  00021207  AA22              mov     AR1, AR2  ; XREF OUT: 0x00000022:MMR_AR1
  00021209  A414              mov     AC0G, T0  ; XREF OUT: 0x00000014:MMR_AC0G
  0002120B  08FDCE            call    sub_20FDC  ; XREF OUT: 0x00020FDC:sub_20FDC
  0002120E  3C19              mov     #1, AR1
  00021210  124C90            cmp     T0 != AR1, TC1
  00021213  6164              bcc     loc_21217, TC1  ; XREF OUT: 0x00021217:loc_21217
loc_21215:
  ; XREF IN: 0x000211DD(Code_Near_Jump)
  00021215  3C17              mov     #1, T3
loc_21217:
  ; XREF IN: 0x00021213(Code_Near_Jump)
  00021217  A938              mov     REA0L, AR1  ; XREF OUT: 0x00000038:dword_38
  00021219  6319              bcc     loc_21221, AR1 != #0  ; XREF OUT: 0x00021221:loc_21221
  0002121B  041765            bcc     loc_21283, T3 != #0  ; XREF OUT: 0x00021283:loc_21283
  0002121E  06011B            b       loc_2133C  ; XREF OUT: 0x0002133C:loc_2133C
loc_21221:
  ; XREF IN: 0x00021219(Code_Near_Jump)
  00021221  040777            bcc     loc_2129B, T3 == #0  ; XREF OUT: 0x0002129B:loc_2129B
  00021224  B014              mov     AC0G << #16, AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  00021226  B016              mov     AC1L << #16, AC0  ; XREF OUT: 0x00000016:MMR_AC1L
  00021228  11453F            || sfts AC0, #-1, AC1
  0002122B  10053F            sfts    AC0, #-1
  0002122E  EB0818            mov     AC1, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021231  2510              || add AC1, AC0
  00021233  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021236  110500            || sfts AC0, #0
  00021239  100830            exp     AC0, T3
  0002123C  ED0808            mov     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002123F  5C0D              sfts    AC0, T3
  00021241  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021244  B010              mov     AC0L << #16, AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00021246  B012              mov     AC0H << #16, AC0  ; XREF OUT: 0x00000012:MMR_AC0H
  00021248  11453F            || sfts AC0, #-1, AC1
  0002124B  AA3A              mov     PMST, AR2  ; XREF OUT: 0x0000003A
  0002124D  11053F            || sfts AC0, #-1
  00021250  EB0C18            mov     AC1, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00021253  2510              || add AC1, AC0
  00021255  EB0C08            mov     AC0, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00021258  23A9              || mov AR2, AR1
  0002125A  2679              sub     T3, AR1
  0002125C  110500            || sfts AC0, #0
  0002125F  100810            exp     AC0, T1
  00021262  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  00021265  239A              || mov AR1, AR2
  00021267  A932              mov     BK03, AR1  ; XREF OUT: 0x00000032:MMR_BK03
  00021269  5D05              || sfts AC0, T1
  0002126B  EB0C08            mov     AC0, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  0002126E  ED0808            mov     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021271  2759              || sub T1, AR1
  00021273  4404              mov     hi(AC0), T0
  00021275  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  00021278  23A5              || mov AR2, T1
  0002127A  4408              mov     hi(AC0), AR0
  0002127C  6C0241A1          call    sub_241A1  ; XREF OUT: 0x000241A1:sub_241A1
  00021280  040418            bcc     loc_2129B, T0 == #0  ; XREF OUT: 0x0002129B:loc_2129B
loc_21283:
  ; XREF IN: 0x0002121B(Code_Near_Jump)
  00021283  A914              mov     AC0G, AR1  ; XREF OUT: 0x00000014:MMR_AC0G
  00021285  C910              mov     AR1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  00021287  A916              mov     AC1L, AR1  ; XREF OUT: 0x00000016:MMR_AC1L
  00021289  C912              mov     AR1, AC0H  ; XREF OUT: 0x00000012:MMR_AC0H
  0002128B  A93A              mov     PMST, AR1  ; XREF OUT: 0x0000003A
  0002128D  C932              mov     AR1, BK03  ; XREF OUT: 0x00000032:MMR_BK03
  0002128F  A91C              mov     T3, AR1  ; XREF OUT: 0x0000001C:word_1C
  00021291  C918              mov     AR1, AC1H  ; XREF OUT: 0x00000018:MMR_AC1H
  00021293  A91E              mov     TRN0, AR1  ; XREF OUT: 0x0000001E:MMR_TRN0
  00021295  C91A              mov     AR1, AC1G  ; XREF OUT: 0x0000001A:MMR_AC1G
  00021297  A93C              mov     XPC, AR1  ; XREF OUT: 0x0000003C:dword_3C
  00021299  C934              mov     AR1, BRC0  ; XREF OUT: 0x00000034:MMR_BRC0
loc_2129B:
  ; XREF IN: 0x00021221(Code_Near_Jump), 0x00021280(Code_Near_Jump)
  0002129B  B310              mov     AC0L << #16, AC3  ; XREF OUT: 0x00000010:MMR_AC0L
  0002129D  10353C            sfts    AC3, #-4, AC0
  000212A0  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  000212A3  A012              mov     AC0H, AC0  ; XREF OUT: 0x00000012:MMR_AC0H
  000212A5  10450D            sfts    AC0, #13, AC1
  000212A8  10430F            add     AC0 << #15, AC1
  000212AB  EB0C18            mov     AC1, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000212AE  ED0818            mov     dbl(ST3_55), AC1  ; XREF OUT: 0x00000008:MMR_ST3_55
  000212B1  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  000212B4  120410            cmp     AC0 < AC1, TC1
  000212B7  6D640081          bcc     loc_2133C, TC1  ; XREF OUT: 0x0002133C:loc_2133C
  000212BB  B012              mov     AC0H << #16, AC0  ; XREF OUT: 0x00000012:MMR_AC0H
  000212BD  10453C            sfts    AC0, #-4, AC1
  000212C0  EB0818            mov     AC1, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  000212C3  A110              mov     AC0L, AC1  ; XREF OUT: 0x00000010:MMR_AC0L
  000212C5  10950D            sfts    AC1, #13, AC2
  000212C8  10930F            add     AC1 << #15, AC2
  000212CB  EB0C28            mov     AC2, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000212CE  ED0828            mov     dbl(ST3_55), AC2  ; XREF OUT: 0x00000008:MMR_ST3_55
  000212D1  ED0C18            mov     dbl(ST0), AC1  ; XREF OUT: 0x0000000C:dword_C
  000212D4  121420            cmp     AC1 < AC2, TC1
  000212D7  046462            bcc     loc_2133C, TC1  ; XREF OUT: 0x0002133C:loc_2133C
  000212DA  EB0C08            mov     AC0, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000212DD  A532              mov     BK03, T1  ; XREF OUT: 0x00000032:MMR_BK03
  000212DF  EB0838            mov     AC3, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  000212E2  D73055            sub     SP, T1  ; XREF OUT: 0x00000030:word_30
  000212E5  11053F            || sfts AC0, #-1
  000212E8  EB0C08            mov     AC0, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000212EB  11753F            || sfts AC3, #-1, AC1
  000212EE  EB0818            mov     AC1, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  000212F1  ED0C28            mov     dbl(ST0), AC2  ; XREF OUT: 0x0000000C:dword_C
  000212F4  ED08A0            add     dbl(ST3_55), AC2  ; XREF OUT: 0x00000008:MMR_ST3_55
  000212F7  4115              || add #1, T1
  000212F9  EB0828            mov     AC2, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  000212FC  2510              || add AC1, AC0
  000212FE  7AF6322A          mov     #-9CEh << #16, AC2
  00021302  5D05              || sfts AC0, T1
  00021304  10A700            sftl    AC2, #0
  00021307  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002130A  59A8              || mpy T2, AC2
  0002130C  EB0C28            mov     AC2, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  0002130F  ED0818            mov     dbl(ST3_55), AC1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00021312  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  00021315  121400            cmp     AC1 < AC0, TC1
  00021318  046421            bcc     loc_2133C, TC1  ; XREF OUT: 0x0002133C:loc_2133C
  0002131B  ED2CBF            mov     dbl(AR6), XAR3  ; XREF OUT: 0x0000002C:MMR_AR6
  0002131E  A934              mov     BRC0, AR1  ; XREF OUT: 0x00000034:MMR_BRC0
  00021320  A410              mov     AC0L, T0  ; XREF OUT: 0x00000010:MMR_AC0L
  00021322  A532              mov     BK03, T1  ; XREF OUT: 0x00000032:MMR_BK03
  00021324  A820              mov     AR0, AR0  ; XREF OUT: 0x00000020:MMR_AR0
  00021326  C961              mov     AR1, *AR3
  00021328  08FD3F            call    sub_2106A  ; XREF OUT: 0x0002106A:sub_2106A
  0002132B  C4C1              mov     T0, *AR6
  0002132D  A532              mov     BK03, T1  ; XREF OUT: 0x00000032:MMR_BK03
  0002132F  A820              mov     AR0, AR0  ; XREF OUT: 0x00000020:MMR_AR0
  00021331  A412              mov     AC0H, T0  ; XREF OUT: 0x00000012:MMR_AC0H
  00021333  08FD34            call    sub_2106A  ; XREF OUT: 0x0002106A:sub_2106A
  00021336  C4D3              mov     T0, *(AR6+T1)
  00021338  3D19              || mov #1, AR1
  0002133A  C936              mov     AR1, RSA0L  ; XREF OUT: 0x00000036
loc_2133C:
  ; XREF IN: 0x0002121E(Code_Near_Jump), 0x000212B7(Code_Near_Jump), 0x000212D7(Code_Near_Jump), 0x00021318(Code_Near_Jump)
  0002133C  A436              mov     RSA0L, T0  ; XREF OUT: 0x00000036
  0002133E  4E20              aadd    #20h, SP
  00021340  50F4              popboth XAR7
  00021342  50E4              popboth XAR6
  00021344  50D4              popboth XAR5
  00021346  3A76              pop     T3, T2
  00021348  4804              ret
