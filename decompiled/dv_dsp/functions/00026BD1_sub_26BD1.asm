; ============================================================================
; Function: sub_26BD1
; Address:  0x00026BD1 - 0x00026CEB (size=282 bytes, chunks=1)
; Callers (1):
;   <- 0x00026D3A (sub_26CEB) [Code_Near_Call]
; Callees (6):
;   -> 0x000277D8 (sub_277D8) [Code_Near_Call]
;   -> 0x000277BF (sub_277BF) [Code_Near_Call]
;   -> 0x00026A31 (sub_26A31) [Code_Near_Call]
;   -> 0x00028756 (sub_28756) [Code_Near_Call]
;   -> 0x00026B22 (sub_26B22) [Code_Near_Call]
;   -> 0x00027841 (sub_27841) [Code_Near_Call]
; ============================================================================

sub_26BD1:
  ; XREF IN: 0x00026D3A(Code_Near_Call)
  00026BD1  3876              psh     T3, T2
  00026BD3  50D5              pshboth XAR5
  00026BD5  50E5              pshboth XAR6
  00026BD7  EC21EE            amar    *AR1, XAR6
  00026BDA  51F5              || pshboth XAR7
  00026BDC  4EEA              aadd    #-16h, SP
  00026BDE  A93C              mov     XPC, AR1  ; XREF OUT: 0x0000003C:dword_3C
  00026BE0  C924              mov     AR1, AR2  ; XREF OUT: 0x00000024:MMR_AR2
  00026BE2  EC61FE            amar    *AR3, XAR7
  00026BE5  A93A              mov     PMST, AR1  ; XREF OUT: 0x0000003A
  00026BE7  C51C              mov     T1, T3  ; XREF OUT: 0x0000001C:word_1C
  00026BE9  ED40BF            mov     dbl(T0), XAR3  ; XREF OUT: 0x00000040:MMR_T0
  00026BEC  C926              mov     AR1, AR3  ; XREF OUT: 0x00000026:MMR_AR3
  00026BEE  EC41DE            amar    *AR2, XAR5
  00026BF1  C41E              mov     T0, TRN0  ; XREF OUT: 0x0000001E:MMR_TRN0
  00026BF3  A513              mov     *AR0(short(#1)), T1
  00026BF5  EC019E            amar    *AR0, XAR1
  00026BF8  A738              mov     REA0L, T3  ; XREF OUT: 0x00000038:dword_38
  00026BFA  8E209B14B50A      mov     XAR3, dbl(AR0)  ; XREF OUT: 0x00000020:MMR_AR0
  00026C00  ECC18E            amar    *AR6, XAR0
  00026C03  23CA              || mov AR4, AR2
  00026C05  6C0277D8          call    sub_277D8  ; XREF OUT: 0x000277D8:sub_277D8
  00026C09  3C06              mov     #0, T2
  00026C0B  9E87              xccpart T3 == #0
  00026C0D  040724            bcc     loc_26C34, T3 == #0  ; XREF OUT: 0x00026C34:loc_26C34
  00026C10  A426              mov     AR3, T0  ; XREF OUT: 0x00000026:MMR_AR3
  00026C12  B0AB              mov     *AR5(T0) << #16, AC0
  00026C14  A424              mov     AR2, T0  ; XREF OUT: 0x00000024:MMR_AR2
  00026C16  B0AB              mov     *AR5(T0) << #16, AC0
  00026C18  11453F            || sfts AC0, #-1, AC1
  00026C1B  A426              mov     AR3, T0  ; XREF OUT: 0x00000026:MMR_AR3
  00026C1D  10053F            sfts    AC0, #-1
  00026C20  B1CB              mov     *AR6(T0) << #16, AC1
  00026C22  2510              || add AC1, AC0
  00026C24  A424              mov     AR2, T0  ; XREF OUT: 0x00000024:MMR_AR2
  00026C26  10553F            sfts    AC1, #-1
  00026C29  B1CB              mov     *AR6(T0) << #16, AC1
  00026C2B  2710              || sub AC1, AC0
  00026C2D  10553F            sfts    AC1, #-1
  00026C30  2610              sub     AC1, AC0
  00026C32  4406              mov     hi(AC0), T2
loc_26C34:
  ; XREF IN: 0x00026C0D(Code_Near_Jump)
  00026C34  EC148E            amar    AC0G, XAR0  ; XREF OUT: 0x00000014:MMR_AC0G
  00026C37  A41E              mov     TRN0, T0  ; XREF OUT: 0x0000001E:MMR_TRN0
  00026C39  6C0277BF          call    sub_277BF  ; XREF OUT: 0x000277BF:sub_277BF
  00026C3D  EC14CE            amar    AC0G, XAR4  ; XREF OUT: 0x00000014:MMR_AC0G
  00026C40  A41E              mov     TRN0, T0  ; XREF OUT: 0x0000001E:MMR_TRN0
  00026C42  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026C45  ECA1BE            amar    *AR5, XAR3
  00026C48  ECC1AE            amar    *AR6, XAR2
  00026C4B  ECA19E            amar    *AR5, XAR1
  00026C4E  08FDE0            call    sub_26A31  ; XREF OUT: 0x00026A31:sub_26A31
  00026C51  EC31BE00B7D8      amar    *(#word_16FB0), XAR3  ; XREF OUT: 0x00016FB0:word_16FB0
  00026C57  E60400            mov     #0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026C5A  EB28B5            mov     XAR3, dbl(AR4)  ; XREF OUT: 0x00000028:MMR_AR4
  00026C5D  EB00F5            mov     XAR7, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00026C60  ED28CF            mov     dbl(AR4), XAR4  ; XREF OUT: 0x00000028:MMR_AR4
  00026C63  EC31EE00CB9F      amar    *(#word_1973E), XAR6  ; XREF OUT: 0x0001973E:word_1973E
  00026C69  EC068E            amar    ST1_55, XAR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00026C6C  3D9A              || mov #9, AR2
  00026C6E  A5D3              mov     *AR6(short(#1)), T1
  00026C70  3D34              || mov #3, T0
  00026C72  EC319E00B7FA      amar    *(#word_16FF4), XAR1  ; XREF OUT: 0x00016FF4:word_16FF4
  00026C78  B483              amar    *AR4+
  00026C7A  3D3B              || mov #3, AR3
  00026C7C  6C028756          call    sub_28756  ; XREF OUT: 0x00028756:sub_28756
  00026C80  EB00F5            mov     XAR7, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00026C83  ED28CF            mov     dbl(AR4), XAR4  ; XREF OUT: 0x00000028:MMR_AR4
  00026C86  3C4B              mov     #4, AR3
  00026C88  3C7A              mov     #7, AR2
  00026C8A  EC0C8E            amar    ST0, XAR0  ; XREF OUT: 0x0000000C:dword_C
  00026C8D  3D44              || mov #4, T0
  00026C8F  EC319E00BDFA      amar    *(#word_17BF4), XAR1  ; XREF OUT: 0x00017BF4:word_17BF4
  00026C95  8AD5              mov     *AR6(short(#2)), T1
  00026C97  C51C04            || aadd #4, AR4
  00026C9A  6C028756          call    sub_28756  ; XREF OUT: 0x00028756:sub_28756
  00026C9E  EC149E            amar    AC0G, XAR1  ; XREF OUT: 0x00000014:MMR_AC0G
  00026CA1  ECA18E            amar    *AR5, XAR0
  00026CA4  ECE1AE            amar    *AR7, XAR2
  00026CA7  08FE78            call    sub_26B22  ; XREF OUT: 0x00026B22:sub_26B22
  00026CAA  A41E              mov     TRN0, T0  ; XREF OUT: 0x0000001E:MMR_TRN0
  00026CAC  A51C              mov     T3, T1  ; XREF OUT: 0x0000001C:word_1C
  00026CAE  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026CB1  EC14BE            amar    AC0G, XAR3  ; XREF OUT: 0x00000014:MMR_AC0G
  00026CB4  ECA1AE            amar    *AR5, XAR2
  00026CB7  ECA18E            amar    *AR5, XAR0
  00026CBA  6C027841          call    sub_27841  ; XREF OUT: 0x00027841:sub_27841
  00026CBE  ED20BF            mov     dbl(AR0), XAR3  ; XREF OUT: 0x00000020:MMR_AR0
  00026CC1  EB6108            mov     AC0, dbl(*AR3)
  00026CC4  040716            bcc     loc_26CDD, T3 == #0  ; XREF OUT: 0x00026CDD:loc_26CDD
  00026CC7  A426              mov     AR3, T0  ; XREF OUT: 0x00000026:MMR_AR3
  00026CC9  B0AB              mov     *AR5(T0) << #16, AC0
  00026CCB  A424              mov     AR2, T0  ; XREF OUT: 0x00000024:MMR_AR2
  00026CCD  10453F            sfts    AC0, #-1, AC1
  00026CD0  5260              mov     T2, hi(AC0)
  00026CD2  B1AB              mov     *AR5(T0) << #16, AC1
  00026CD4  2710              || sub AC1, AC0
  00026CD6  10553F            sfts    AC1, #-1
  00026CD9  2610              sub     AC1, AC0
  00026CDB  4406              mov     hi(AC0), T2
loc_26CDD:
  ; XREF IN: 0x00026CC4(Code_Near_Jump)
  00026CDD  4E16              aadd    #16h, SP
  00026CDF  2264              mov     T2, T0
  00026CE1  51F4              || popboth XAR7
  00026CE3  50E4              popboth XAR6
  00026CE5  50D4              popboth XAR5
  00026CE7  3A76              pop     T3, T2
  00026CE9  4804              ret
