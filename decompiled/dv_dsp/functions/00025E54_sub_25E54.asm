; ============================================================================
; Function: sub_25E54
; Address:  0x00025E54 - 0x00025F2D (size=217 bytes, chunks=1)
; Callers (1):
;   <- 0x000261F8 (sub_261C8) [Code_Near_Call]
; Callees (1):
;   -> 0x0002A6B1 (sub_2A6B1) [Code_Near_Call]
; ============================================================================

sub_25E54:
  ; XREF IN: 0x000261F8(Code_Near_Call)
  00025E54  3876              psh     T3, T2
  00025E56  50D5              pshboth XAR5
  00025E58  50E5              pshboth XAR6
  00025E5A  50F5              pshboth XAR7
  00025E5C  4EF6              aadd    #-0Ah, SP
  00025E5E  EC41DE            amar    *AR2, XAR5
  00025E61  EC21EE            amar    *AR1, XAR6
  00025E64  EB0485            mov     XAR0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00025E67  A724              mov     AR2, T3  ; XREF OUT: 0x00000024:MMR_AR2
  00025E69  ED20FF            mov     dbl(AR0), XAR7  ; XREF OUT: 0x00000020:MMR_AR0
  00025E6C  C410              mov     T0, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  00025E6E  EB0CC5            mov     XAR4, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00025E71  EB08B5            mov     XAR3, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00025E74  ECC18E            amar    *AR6, XAR0
  00025E77  3C43              mov     #4, AC3
  00025E79  76001068          mov     #10h, T2
  00025E7D  126470            cmp     T2 < T3, TC1
  00025E80  4013              add     #1, AC3
  00025E82  9EE4              xccpart TC1
  00025E84  4456              sfts    T2, #1
  00025E86  126470            cmp     T2 < T3, TC1
  00025E89  4013              add     #1, AC3
  00025E8B  9EE4              xccpart TC1
  00025E8D  3433              neg     AC3
  00025E8F  C312              mov     AC3, AC0H  ; XREF OUT: 0x00000012:MMR_AC0H
  00025E91  ECE1AE            amar    *AR7, XAR2
  00025E94  2356              || mov T1, T2
  00025E96  ECE19E            amar    *AR7, XAR1
  00025E99  2374              || mov T3, T0
  00025E9B  6C02A6B1          call    sub_2A6B1  ; XREF OUT: 0x0002A6B1:sub_2A6B1
  00025E9F  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00025EA2  BC61              mov     hi(AC0), *AR3
  00025EA4  5060              sftl    T2, #1
  00025EA6  D6C196            add     *AR6, T2, AR1
  00025EA9  8A63              mov     *AR3, AR1
  00025EAB  09C9              || mov AR1, *AR6
  00025EAD  040966            bcc     loc_25F16, AR1 == #0  ; XREF OUT: 0x00025F16:loc_25F16
  00025EB0  AA10              mov     AC0L, AR2  ; XREF OUT: 0x00000010:MMR_AC0L
  00025EB2  22A0              mov     AR2, AC0
  00025EB4  10050A            sfts    AC0, #10
  00025EB7  10053C            sfts    AC0, #-4
  00025EBA  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00025EBD  47A3              || bset M40
  00025EBF  3C02              mov     #0, AC2
  00025EC1  ED0038            mov     dbl(IER0), AC3  ; XREF OUT: 0x00000000:MMR_IER0
  00025EC4  04372D            bcc     loc_25EF4, T3 <= #0  ; XREF OUT: 0x00025EF4:loc_25EF4
  00025EC7  7C0001B7          sub     #1, T3, AR3
  00025ECB  52BE              mov     AR3, BRC0
  00025ECD  EC31CE00C65A      amar    *(#word_18CB4), XAR4  ; XREF OUT: 0x00018CB4:word_18CB4
  00025ED3  ECE19E            amar    *AR7, XAR1
  00025ED6  ED0CAF            mov     dbl(ST0), XAR2  ; XREF OUT: 0x0000000C:dword_C
  00025ED9  A712              mov     AC0H, T3  ; XREF OUT: 0x00000012:MMR_AC0H
  00025EDB  20                nop
  00025EDC  4A91              rptblocal loc_25EF1  ; XREF OUT: 0x00025EF1:loc_25EF1
  00025EDE  4763              || bset FRCT
  00025EE0  D32308            sqrm    *AR1+, AC0
  00025EE3  4534              || mov hi(AC3), T0
  00025EE5  4405              mov     hi(AC0), T1
  00025EE7  D38B15            mpym    *AR4(T0), T1, AC1
  00025EEA  5C5D              sfts    AC1, T3
  00025EEC  809D14            mov     *AR4(T0), *AR2+
  00025EEF  2512              || add AC1, AC2
loc_25EF1:
  ; XREF IN: 0x00025EDC(Data_Informational)
  00025EF1  ED00F0            add     dbl(IER0), AC3  ; XREF OUT: 0x00000000:MMR_IER0
loc_25EF4:
  ; XREF IN: 0x00025EC4(Code_Near_Jump)
  00025EF4  4662              bclr    FRCT
  00025EF6  102900            mant    AC2, AC0
  00025EF9  ED08BF            mov     dbl(ST3_55), XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  00025EFC  768000A8          mov     #-8000h, AR2
  00025F00  4409              mov     hi(AC0), AR1
  00025F02  129CA0            cmp     AR1 != AR2, TC1
  00025F05  D71244            sub     AC0H, T0  ; XREF OUT: 0x00000012:MMR_AC0H
  00025F08  2446              add     T0, T2
  00025F0A  8CA1              mov     AR1, *AR5
  00025F0C  89C6              || mov T2, *AR3
  00025F0E  FBA18001          mov     #-7FFFh, *AR5
  00025F12  9EF4              xccpart !TC1
  00025F14  4A09              b       loc_25F1F  ; XREF OUT: 0x00025F1F:loc_25F1F
loc_25F16:
  ; XREF IN: 0x00025EAD(Code_Near_Jump)
  00025F16  ED08BF            mov     dbl(ST3_55), XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  00025F19  E66100            mov     #0, *AR3
  00025F1C  E6A100            mov     #0, *AR5
loc_25F1F:
  ; XREF IN: 0x00025F14(Code_Near_Jump)
  00025F1F  46A2              bclr    M40
  00025F21  4E0A              aadd    #0Ah, SP
  00025F23  50F4              popboth XAR7
  00025F25  50E4              popboth XAR6
  00025F27  50D4              popboth XAR5
  00025F29  3A76              pop     T3, T2
  00025F2B  4804              ret
