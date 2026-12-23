; ============================================================================
; Function: sub_10AD1
; Address:  0x00010AD1 - 0x00010B8E (size=189 bytes, chunks=1)
; Callers (1):
;   <- 0x00010B9D (sub_10B8E) [Code_Near_Call]
; ============================================================================

sub_10AD1:
  ; XREF IN: 0x00010B9D(Code_Near_Call)
  00010AD1  5066              psh     T2
  00010AD3  5076              psh     T3
  00010AD5  50D5              pshboth XAR5
  00010AD7  50E5              pshboth XAR6
  00010AD9  50F5              pshboth XAR7
  00010ADB  EC31AE004572      amar    *(#word_8AE4), XAR2  ; XREF OUT: 0x00008AE4:word_8AE4
  00010AE1  EC31BE004745      amar    *(#word_8E8A), XAR3  ; XREF OUT: 0x00008E8A:word_8E8A
  00010AE7  3C04              mov     #0, T0
  00010AE9  3C09              mov     #0, AR1
  00010AEB  3C08              mov     #0, AR0
  00010AED  3C06              mov     #0, T2
  00010AEF  3C07              mov     #0, T3
  00010AF1  3C0C              mov     #0, AR4
  00010AF3  3C2E              mov     #2, AR6
  00010AF5  760029D8          mov     #29h, AR5
  00010AF9  3C8F              mov     #8, AR7
loc_10AFB:
  ; XREF IN: 0x00010B1E(Code_Near_Jump), 0x00010B75(Code_Near_Jump), 0x00010B7C(Code_Near_Jump)
  00010AFB  040C27            bcc     loc_10B25, AR4 == #0  ; XREF OUT: 0x00010B25:loc_10B25
  00010AFE  3C45              mov     #4, T1
  00010B00  12C454            cmpu    AR4 < T1, TC1
  00010B03  21                || nop
  00010B04  04642C            bcc     loc_10B33, TC1  ; XREF OUT: 0x00010B33:loc_10B33
  00010B07  22C5              mov     AR4, T1
  00010B09  7B7FFC55          add     #7FFCh, T1
  00010B0D  5050              sftl    T1, #1
  00010B0F  18FF55            and     #0FFh, T1, T1
  00010B12  4A27              b       loc_10B3B  ; XREF OUT: 0x00010B3B:loc_10B3B
loc_10B14:
  ; XREF IN: 0x00010B67(Code_Near_Jump), 0x00010B6E(Code_Near_Jump)
  00010B14  C963              mov     AR1, *AR3+
  00010B16  3C09              mov     #0, AR1
  00010B18  3C85              mov     #8, T1
  00010B1A  12CC54            cmpu    AR4 != T1, TC1
  00010B1D  21                || nop
  00010B1E  0464DA            bcc     loc_10AFB, TC1  ; XREF OUT: 0x00010AFB:loc_10AFB
  00010B21  4014              add     #1, T0
  00010B23  3C0C              mov     #0, AR4
loc_10B25:
  ; XREF IN: 0x00010AFB(Code_Near_Jump)
  00010B25  76002958          mov     #29h, T1
  00010B29  124C54            cmpu    T0 != T1, TC1
  00010B2C  21                || nop
  00010B2D  3C07              mov     #0, T3
  00010B2F  A743              mov     *AR2+, T3
  00010B31  9E64              || xcc TC1
loc_10B33:
  ; XREF IN: 0x00010B04(Code_Near_Jump)
  00010B33  22C0              mov     AR4, AC0
  00010B35  104701            sftl    AC0, #1, AC1
  00010B38  18FF51            and     #0FFh, AC1, T1
loc_10B3B:
  ; XREF IN: 0x00010B12(Code_Near_Jump)
  00010B3B  180107            and     #1, T3, AC0
  00010B3E  2C06              xor     AC0, T2
  00010B40  18FF26            and     #0FFh, T2, AC2
  00010B43  7B000165          add     #1, T1, T2
  00010B47  5C68              sftl    AC2, T2, AC1
  00010B49  18FF61            and     #0FFh, AC1, T2
  00010B4C  2281              mov     AR0, AC1
  00010B4E  2C21              xor     AC2, AC1
  00010B50  5C54              sftl    AC1, T1
  00010B52  2596              || add AR1, T2
  00010B54  18FF91            and     #0FFh, AC1, AR1
  00010B57  2469              add     T2, AR1
  00010B59  2286              mov     AR0, T2
  00010B5B  2208              mov     AC0, AR0
  00010B5D  5071              sftl    T3, #-1
  00010B5F  401C              add     #1, AR4
  00010B61  3C45              mov     #4, T1
  00010B63  12C054            cmpu    AR4 == T1, TC1
  00010B66  21                || nop
  00010B67  0464AA            bcc     loc_10B14, TC1  ; XREF OUT: 0x00010B14:loc_10B14
  00010B6A  12C0F4            cmpu    AR4 == AR7, TC1
  00010B6D  21                || nop
  00010B6E  0464A3            bcc     loc_10B14, TC1  ; XREF OUT: 0x00010B14:loc_10B14
  00010B71  12CCE4            cmpu    AR4 != AR6, TC1
  00010B74  21                || nop
  00010B75  046483            bcc     loc_10AFB, TC1  ; XREF OUT: 0x00010AFB:loc_10AFB
  00010B78  124CD4            cmpu    T0 != AR5, TC1
  00010B7B  21                || nop
  00010B7C  6D64FF7B          bcc     loc_10AFB, TC1  ; XREF OUT: 0x00010AFB:loc_10AFB
  00010B80  C961              mov     AR1, *AR3
  00010B82  50F4              popboth XAR7
  00010B84  50E4              popboth XAR6
  00010B86  50D4              popboth XAR5
  00010B88  5072              pop     T3
  00010B8A  5062              pop     T2
  00010B8C  4804              ret
