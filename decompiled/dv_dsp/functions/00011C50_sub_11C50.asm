; ============================================================================
; Function: sub_11C50
; Address:  0x00011C50 - 0x00011D2F (size=223 bytes, chunks=1)
; Callers (1):
;   <- 0x00011D7D (sub_11D2F) [Code_Near_Call]
; ============================================================================

sub_11C50:
  ; XREF IN: 0x00011D7D(Code_Near_Call)
  00011C50  5066              psh     T2
  00011C52  5076              psh     T3
  00011C54  50D5              pshboth XAR5
  00011C56  50E5              pshboth XAR6
  00011C58  50F5              pshboth XAR7
  00011C5A  EC31BE004745      amar    *(#word_8E8A), XAR3  ; XREF OUT: 0x00008E8A:word_8E8A
  00011C60  EC31AE0045AE      amar    *(#word_8B5C), XAR2  ; XREF OUT: 0x00008B5C:word_8B5C
  00011C66  3C0E              mov     #0, AR6
  00011C68  3C0C              mov     #0, AR4
  00011C6A  3C05              mov     #0, T1
  00011C6C  3C09              mov     #0, AR1
  00011C6E  3C01              mov     #0, AC1
  00011C70  3C24              mov     #2, T0
  00011C72  3C03              mov     #0, AC3
  00011C74  3C37              mov     #3, T3
  00011C76  3C1D              mov     #1, AR5
  00011C78  1714B9            || mov #14Bh, BRC0
  00011C7B  0E009F            rptb    loc_11D1F  ; XREF OUT: 0x00011D1F:loc_11D1F
  00011C7E  3D86              || mov #8, T2
  00011C80  7DFFFBFE          and     #0FFFBh, AR6, AR7
  00011C84  A163              mov     *AR3+, AC1
  00011C86  9E0F              || xcc AR7 == #0
  00011C88  A361              mov     *AR3, AC3
  00011C8A  9E0F              || xcc AR7 == #0
  00011C8C  040951            bcc     loc_11CE0, AR1 == #0  ; XREF OUT: 0x00011CE0:loc_11CE0
  00011C8F  1290D4            cmpu    AR1 == AR5, TC1
  00011C92  21                || nop
  00011C93  046436            bcc     loc_11CCC, TC1  ; XREF OUT: 0x00011CCC:loc_11CCC
  00011C96  129044            cmpu    AR1 == T0, TC1
  00011C99  21                || nop
  00011C9A  04641B            bcc     loc_11CB8, TC1  ; XREF OUT: 0x00011CB8:loc_11CB8
  00011C9D  129074            cmpu    AR1 == T3, TC1
  00011CA0  21                || nop
  00011CA1  04744E            bcc     loc_11CF2, !TC1  ; XREF OUT: 0x00011CF2:loc_11CF2
  00011CA4  7A00000A          mov     #0 << #16, AC0
  00011CA8  7DFFFF21          and     #0FFFFh, AC1, AC2
  00011CAC  7E4D4A00          or      #4D4Ah, AC0, AC0
  00011CB0  2420              add     AC2, AC0
  00011CB2  900C              mov     AC0, XAR4
  00011CB4  AC81              mov     *AR4, AR4
  00011CB6  4A3A              b       loc_11CF2  ; XREF OUT: 0x00011CF2:loc_11CF2
loc_11CB8:
  ; XREF IN: 0x00011C9A(Code_Near_Jump)
  00011CB8  7A00000A          mov     #0 << #16, AC0
  00011CBC  7DFFFF21          and     #0FFFFh, AC1, AC2
  00011CC0  7E4C4A00          or      #4C4Ah, AC0, AC0
  00011CC4  2420              add     AC2, AC0
  00011CC6  900C              mov     AC0, XAR4
  00011CC8  AC81              mov     *AR4, AR4
  00011CCA  4A26              b       loc_11CF2  ; XREF OUT: 0x00011CF2:loc_11CF2
loc_11CCC:
  ; XREF IN: 0x00011C93(Code_Near_Jump)
  00011CCC  7A00000A          mov     #0 << #16, AC0
  00011CD0  7DFFFF21          and     #0FFFFh, AC1, AC2
  00011CD4  7E4B4A00          or      #4B4Ah, AC0, AC0
  00011CD8  2420              add     AC2, AC0
  00011CDA  900C              mov     AC0, XAR4
  00011CDC  AC81              mov     *AR4, AR4
  00011CDE  4A12              b       loc_11CF2  ; XREF OUT: 0x00011CF2:loc_11CF2
loc_11CE0:
  ; XREF IN: 0x00011C8C(Code_Near_Jump)
  00011CE0  7A00000A          mov     #0 << #16, AC0
  00011CE4  7DFFFF21          and     #0FFFFh, AC1, AC2
  00011CE8  7E4A4A00          or      #4A4Ah, AC0, AC0
  00011CEC  2420              add     AC2, AC0
  00011CEE  900C              mov     AC0, XAR4
  00011CF0  AC81              mov     *AR4, AR4
loc_11CF2:
  ; XREF IN: 0x00011CA1(Code_Near_Jump), 0x00011CB6(Code_Near_Jump), 0x00011CCA(Code_Near_Jump), 0x00011CDE(Code_Near_Jump)
  00011CF2  18039C            and     #3, AR4, AR1
  00011CF5  2250              mov     T1, AC0
  00011CF7  76FFFE50          bfxtr   #0FFFEh, AC0, T1
  00011CFB  7D1FF00C          and     #1FF0h, AR4, AC0
  00011CFF  100703            sftl    AC0, #3
  00011D02  2450              add     T1, AC0
  00011D04  18FF50            and     #0FFh, AC0, T1
  00011D07  401E              add     #1, AR6
  00011D09  12EC64            cmpu    AR6 != T2, TC1
  00011D0C  21                || nop
  00011D0D  C543              mov     T1, *AR2+
  00011D0F  9E74              || xcc !TC1
  00011D11  3C0E              mov     #0, AR6
  00011D13  9EF4              xccpart !TC1
  00011D15  76FFFC11          bfxtr   #0FFFCh, AC1, AC1
  00011D19  180303            and     #3, AC3, AC0
  00011D1C  104106            or      AC0 << #6, AC1
loc_11D1F:
  ; XREF IN: 0x00011C7B(Data_Informational)
  00011D1F  76FFFC33          bfxtr   #0FFFCh, AC3, AC3
  00011D23  50F4              popboth XAR7
  00011D25  50E4              popboth XAR6
  00011D27  50D4              popboth XAR5
  00011D29  5072              pop     T3
  00011D2B  5062              pop     T2
  00011D2D  4804              ret
