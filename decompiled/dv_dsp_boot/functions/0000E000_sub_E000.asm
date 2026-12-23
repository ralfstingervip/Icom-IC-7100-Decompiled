; ============================================================================
; Function: sub_E000
; Address:  0x0000E000 - 0x0000E233 (size=563 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E235 (sub_E233) [Code_Near_Call]
; Callees (1):
;   -> 0x0000E70B (sub_E70B) [Code_Near_Call]
; ============================================================================

sub_E000:
  ; XREF IN: 0x0000E235(Code_Near_Call), 0x0000F2B0(Data_Read)
  0000E000  5066              psh     T2
  0000E002  5076              psh     T3
  0000E004  50D5              pshboth XAR5
  0000E006  50F5              pshboth XAR7
  0000E008  50E5              pshboth XAR6
  0000E00A  F79AFF7A98        add     #-86h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0000E00F  904E              mov     XSP, XAR6
  0000E011  3C17              mov     #1, T3
  0000E013  3C06              mov     #0, T2
  0000E015  3C00              mov     #0, AC0
  0000E017  EBCD080080        mov     AC0, dbl(*AR6(#80h))
  0000E01C  3C20              mov     #2, AC0
  0000E01E  EBCD080082        mov     AC0, dbl(*AR6(#82h))
  0000E023  EC31BE010000      amar    *(#word_20000), XAR3  ; XREF OUT: 0x00020000:word_20000
  0000E029  EBCDB50084        mov     XAR3, dbl(*AR6(#84h))
  0000E02E  3C6F              mov     #6, AR7
  0000E030  EC31DE008000      amar    *(#word_10000), XAR5  ; XREF OUT: 0x00010000:word_10000
loc_E036:
  ; XREF IN: 0x0000E21C(Code_Near_Jump)
  0000E036  9048              mov     XSP, XAR0
  0000E038  A4CD0083          mov     *AR6(#83h), T0
  0000E03C  EDCD080084        mov     dbl(*AR6(#84h)), AC0
  0000E041  6C00E70B          call    sub_E70B  ; XREF OUT: 0x0000E70B:sub_E70B
  0000E045  EDCD080084        mov     dbl(*AR6(#84h)), AC0
  0000E04A  EDCD000082        add     dbl(*AR6(#82h)), AC0
  0000E04F  EBCD080084        mov     AC0, dbl(*AR6(#84h))
  0000E054  EDCD080082        mov     dbl(*AR6(#82h)), AC0
  0000E059  180100            and     #1, AC0, AC0
  0000E05C  6600              bcc     loc_E06A, AC0 == #0  ; XREF OUT: 0x0000E06A:loc_E06A
  0000E05E  EDCD080084        mov     dbl(*AR6(#84h)), AC0
  0000E063  4010              add     #1, AC0
  0000E065  EBCD080084        mov     AC0, dbl(*AR6(#84h))
loc_E06A:
  ; XREF IN: 0x0000E05C(Code_Near_Jump)
  0000E06A  3C39              mov     #3, AR1
  0000E06C  129460            cmp     AR1 < T2, TC1
  0000E06F  21                || nop
  0000E070  046423            bcc     loc_E096, TC1  ; XREF OUT: 0x0000E096:loc_E096
  0000E073  126090            cmp     T2 == AR1, TC1
  0000E076  21                || nop
  0000E077  6D6400F2          bcc     loc_E16D, TC1  ; XREF OUT: 0x0000E16D:loc_E16D
  0000E07B  6D06014A          bcc     loc_E1C9, T2 == #0  ; XREF OUT: 0x0000E1C9:loc_E1C9
  0000E07F  3C19              mov     #1, AR1
  0000E081  126094            cmpu    T2 == AR1, TC1
  0000E084  21                || nop
  0000E085  6D64017E          bcc     loc_E207, TC1  ; XREF OUT: 0x0000E207:loc_E207
  0000E089  3C29              mov     #2, AR1
  0000E08B  126094            cmpu    T2 == AR1, TC1
  0000E08E  21                || nop
  0000E08F  6D640169          bcc     loc_E1FC, TC1  ; XREF OUT: 0x0000E1FC:loc_E1FC
  0000E093  06017A            b       loc_E210  ; XREF OUT: 0x0000E210:loc_E210
loc_E096:
  ; XREF IN: 0x0000E070(Code_Near_Jump)
  0000E096  3C49              mov     #4, AR1
  0000E098  126094            cmpu    T2 == AR1, TC1
  0000E09B  21                || nop
  0000E09C  6D640084          bcc     loc_E124, TC1  ; XREF OUT: 0x0000E124:loc_E124
  0000E0A0  3C59              mov     #5, AR1
  0000E0A2  126094            cmpu    T2 == AR1, TC1
  0000E0A5  21                || nop
  0000E0A6  6D740166          bcc     loc_E210, !TC1  ; XREF OUT: 0x0000E210:loc_E210
  0000E0AA  EDCD080082        mov     dbl(*AR6(#82h)), AC0
  0000E0AF  040023            bcc     loc_E0D5, AC0 == #0  ; XREF OUT: 0x0000E0D5:loc_E0D5
  0000E0B2  904A              mov     XSP, XAR2
  0000E0B4  3C00              mov     #0, AC0
loc_E0B6:
  ; XREF IN: 0x0000E0D2(Code_Near_Jump)
  0000E0B6  90A1              mov     XAR2, AC1
  0000E0B8  2401              add     AC0, AC1
  0000E0BA  901B              mov     AC1, XAR3
  0000E0BC  A161              mov     *AR3, AC1
  0000E0BE  DF7393            mov     uns(low_byte(*(AR3+T1))), AR1
  0000E0C1  115708            || sftl AC1, #8
  0000E0C4  2419              add     AC1, AR1
  0000E0C6  C9A3              mov     AR1, *AR5+
  0000E0C8  4020              add     #2, AC0
  0000E0CA  EDCD180082        mov     dbl(*AR6(#82h)), AC1
  0000E0CF  120414            cmpu    AC0 < AC1, TC1
  0000E0D2  0464E1            bcc     loc_E0B6, TC1  ; XREF OUT: 0x0000E0B6:loc_E0B6
loc_E0D5:
  ; XREF IN: 0x0000E0AF(Code_Near_Jump)
  0000E0D5  EDCD080080        mov     dbl(*AR6(#80h)), AC0
  0000E0DA  EDCD020082        sub     dbl(*AR6(#82h)), AC0
  0000E0DF  EBCD080080        mov     AC0, dbl(*AR6(#80h))
  0000E0E4  EDCD080080        mov     dbl(*AR6(#80h)), AC0
  0000E0E9  04002C            bcc     loc_E118, AC0 == #0  ; XREF OUT: 0x0000E118:loc_E118
  0000E0EC  76008018          mov     #80h, AC1
  0000E0F0  EDCD080080        mov     dbl(*AR6(#80h)), AC0
  0000E0F5  120414            cmpu    AC0 < AC1, TC1
  0000E0F8  76008008          mov     #80h, AC0
  0000E0FC  9674              xcc     !TC1
  0000E0FE  EBCD080082        mov     AC0, dbl(*AR6(#82h))
  0000E103  9664              xcc     TC1
  0000E105  EDCD080080        mov     dbl(*AR6(#80h)), AC0
  0000E10A  7DFFFF00          and     #0FFFFh, AC0, AC0
  0000E10E  9664              xcc     TC1
  0000E110  EBCD080082        mov     AC0, dbl(*AR6(#82h))
  0000E115  0600F8            b       loc_E210  ; XREF OUT: 0x0000E210:loc_E210
loc_E118:
  ; XREF IN: 0x0000E0E9(Code_Near_Jump)
  0000E118  3C36              mov     #3, T2
  0000E11A  3C20              mov     #2, AC0
  0000E11C  EBCD080082        mov     AC0, dbl(*AR6(#82h))
  0000E121  0600EC            b       loc_E210  ; XREF OUT: 0x0000E210:loc_E210
loc_E124:
  ; XREF IN: 0x0000E09C(Code_Near_Jump)
  0000E124  DF0205            mov     uns(IFR0), AC0  ; XREF OUT: 0x00000002:MMR_IFR0
  0000E127  DF0015            mov     uns(IER0), AC1  ; XREF OUT: 0x00000000:MMR_IER0
  0000E12A  A906              mov     ST1_55, AR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  0000E12C  111308            || add AC1 << #8, AC0
  0000E12F  100708            sftl    AC0, #8
  0000E132  18FF19            and     #0FFh, AR1, AC1
  0000E135  DF040D            add     uns(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0000E138  100708            sftl    AC0, #8
  0000E13B  2401              add     AC0, AC1
  0000E13D  76008028          mov     #80h, AC2
  0000E141  EDCD080080        mov     dbl(*AR6(#80h)), AC0
  0000E146  120424            cmpu    AC0 < AC2, TC1
  0000E149  76008008          mov     #80h, AC0
  0000E14D  9674              xcc     !TC1
  0000E14F  EBCD080082        mov     AC0, dbl(*AR6(#82h))
  0000E154  9664              xcc     TC1
  0000E156  EDCD080080        mov     dbl(*AR6(#80h)), AC0
  0000E15B  7DFFFF00          and     #0FFFFh, AC0, AC0
  0000E15F  9664              xcc     TC1
  0000E161  EBCD080082        mov     AC0, dbl(*AR6(#82h))
  0000E166  901D              mov     AC1, XAR5
  0000E168  4016              add     #1, T2
  0000E16A  0600A3            b       loc_E210  ; XREF OUT: 0x0000E210:loc_E210
loc_E16D:
  ; XREF IN: 0x0000E077(Code_Near_Jump)
  0000E16D  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  0000E16F  DF0015            mov     uns(IER0), AC1  ; XREF OUT: 0x00000000:MMR_IER0
  0000E172  19FF09            || and #0FFh, AR1, AC0
  0000E175  101308            add     AC1 << #8, AC0
  0000E178  1A0010            or      #0, AC0, AC1
  0000E17B  EBCD180080        mov     AC1, dbl(*AR6(#80h))
  0000E180  EDCD180080        mov     dbl(*AR6(#80h)), AC1
  0000E185  04013A            bcc     loc_E1C2, AC1 == #0  ; XREF OUT: 0x0000E1C2:loc_E1C2
  0000E188  EDCD180080        mov     dbl(*AR6(#80h)), AC1
  0000E18D  4031              add     #3, AC1
  0000E18F  7DFFFE11          and     #0FFFEh, AC1, AC1
  0000E193  EBCD180080        mov     AC1, dbl(*AR6(#80h))
  0000E198  4030              add     #3, AC0
  0000E19A  7DFFFE00          and     #0FFFEh, AC0, AC0
  0000E19E  180310            and     #3, AC0, AC1
  0000E1A1  4220              sub     #2, AC0
  0000E1A3  9601              xcc     AC1 == #0
  0000E1A5  EBCD080080        mov     AC0, dbl(*AR6(#80h))
  0000E1AA  EDCD080080        mov     dbl(*AR6(#80h)), AC0
  0000E1AF  5000              sftl    AC0, #1
  0000E1B1  EBCD080080        mov     AC0, dbl(*AR6(#80h))
  0000E1B6  4016              add     #1, T2
  0000E1B8  3C40              mov     #4, AC0
  0000E1BA  EBCD080082        mov     AC0, dbl(*AR6(#82h))
  0000E1BF  06004E            b       loc_E210  ; XREF OUT: 0x0000E210:loc_E210
loc_E1C2:
  ; XREF IN: 0x0000E185(Code_Near_Jump)
  0000E1C2  3C66              mov     #6, T2
  0000E1C4  060047            b       loc_E210  ; XREF OUT: 0x0000E210:loc_E210
  0000E1C7  3D07              || mov #0, T3
loc_E1C9:
  ; XREF IN: 0x0000E07B(Code_Near_Jump)
  0000E1C9  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  0000E1CB  DF0015            mov     uns(IER0), AC1  ; XREF OUT: 0x00000000:MMR_IER0
  0000E1CE  19FF09            || and #0FFh, AR1, AC0
  0000E1D1  101308            add     AC1 << #8, AC0
  0000E1D4  EBCD080080        mov     AC0, dbl(*AR6(#80h))
  0000E1D9  7609AA18          mov     #9AAh, AC1
  0000E1DD  EDCD080080        mov     dbl(*AR6(#80h)), AC0
  0000E1E2  120014            cmpu    AC0 == AC1, TC1
  0000E1E5  3C66              mov     #6, T2
  0000E1E7  9EF4              xccpart !TC1
  0000E1E9  3C17              mov     #1, T3
  0000E1EB  9EF4              xccpart !TC1
  0000E1ED  4016              add     #1, T2
  0000E1EF  9EE4              xccpart TC1
  0000E1F1  3C40              mov     #4, AC0
  0000E1F3  9664              xcc     TC1
  0000E1F5  EBCD080082        mov     AC0, dbl(*AR6(#82h))
  0000E1FA  4A14              b       loc_E210  ; XREF OUT: 0x0000E210:loc_E210
loc_E1FC:
  ; XREF IN: 0x0000E08F(Code_Near_Jump)
  0000E1FC  4016              add     #1, T2
  0000E1FE  3C20              mov     #2, AC0
  0000E200  EBCD080082        mov     AC0, dbl(*AR6(#82h))
  0000E205  4A09              b       loc_E210  ; XREF OUT: 0x0000E210:loc_E210
loc_E207:
  ; XREF IN: 0x0000E085(Code_Near_Jump)
  0000E207  4016              add     #1, T2
  0000E209  3C20              mov     #2, AC0
  0000E20B  EBCD080082        mov     AC0, dbl(*AR6(#82h))
loc_E210:
  ; XREF IN: 0x0000E093(Code_Near_Jump), 0x0000E0A6(Code_Near_Jump), 0x0000E115(Code_Near_Jump), 0x0000E121(Code_Near_Jump), 0x0000E16A(Code_Near_Jump), 0x0000E1BF(Code_Near_Jump), 0x0000E1C4(Code_Near_Jump), 0x0000E1FA(Code_Near_Jump), ... (+1)
  0000E210  904B              mov     XSP, XAR3
  0000E212  4C7F              rpt     #7Fh
  0000E214  FB6300FF          mov     #0FFh, *AR3+
  0000E218  1264F4            cmpu    T2 < AR7, TC1
  0000E21B  21                || nop
  0000E21C  6D64FE16          bcc     loc_E036, TC1  ; XREF OUT: 0x0000E036:loc_E036
  0000E220  2274              mov     T3, T0
  0000E222  F79A008698        add     #86h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0000E227  50E4              popboth XAR6
  0000E229  50F4              popboth XAR7
  0000E22B  50D4              popboth XAR5
  0000E22D  5072              pop     T3
  0000E22F  5062              pop     T2
  0000E231  4804              ret
