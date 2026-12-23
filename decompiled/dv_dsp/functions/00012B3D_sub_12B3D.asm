; ============================================================================
; Function: sub_12B3D
; Address:  0x00012B3D - 0x00012D5C (size=543 bytes, chunks=1)
; Callers (1):
;   <- 0x00014D67 (sub_14CF8) [Code_Near_Call]
; Callees (5):
;   -> 0x00011F4C (sub_11F4C) [Code_Near_Call]
;   -> 0x0000A6DF (sub_A6DF) [Code_Near_Call]
;   -> 0x000126D3 (sub_126D3) [Code_Near_Call]
;   -> 0x0001991B (sub_1991B) [Code_Near_Call]
;   -> 0x0001219D (sub_1219D) [Code_Near_Call]
; ============================================================================

sub_12B3D:
  ; XREF IN: 0x00014D67(Code_Near_Call)
  00012B3D  5066              psh     T2
  00012B3F  5076              psh     T3
  00012B41  50D5              pshboth XAR5
  00012B43  50E5              pshboth XAR6
  00012B45  4EFD              aadd    #-3, SP
  00012B47  2247              mov     T0, T3
  00012B49  C700              mov     T3, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00012B4B  A931004A24        mov     *(#word_9448), AR1  ; XREF OUT: 0x00009448:word_9448
  00012B50  6D190169          bcc     loc_12CBD, AR1 != #0  ; XREF OUT: 0x00012CBD:loc_12CBD
  00012B54  A931004A18        mov     *(#word_9430), AR1  ; XREF OUT: 0x00009430:word_9430
  00012B59  6D090160          bcc     loc_12CBD, AR1 == #0  ; XREF OUT: 0x00012CBD:loc_12CBD
  00012B5D  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00012B5F  C902              mov     AR1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012B61  EC31DE018000      amar    *(#word_30000), XAR5  ; XREF OUT: 0x00030000:word_30000
  00012B67  7600F858          mov     #0F8h, T1
  00012B6B  ECA1BE            amar    *AR5, XAR3
  00012B6E  B46F02E0          amar    *+AR3(#2E0h)
  00012B72  A461              mov     *AR3, T0
  00012B74  08F3D5            call    sub_11F4C  ; XREF OUT: 0x00011F4C:sub_11F4C
  00012B77  B4AF0298          amar    *+AR5(#298h)
  00012B7B  160479            mov     #47h, BRC0
  00012B7E  4A82              rptblocal loc_12B84  ; XREF OUT: 0x00012B84:loc_12B84
  00012B80  2346              || mov T0, T2
  00012B82  A9A3              mov     *AR5+, AR1
loc_12B84:
  ; XREF IN: 0x00012B7E(Data_Informational)
  00012B84  C9A1              mov     AR1, *AR5
  00012B86  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00012B88  EC31DE018000      amar    *(#word_30000), XAR5  ; XREF OUT: 0x00030000:word_30000
  00012B8E  C9AD0298          mov     AR1, *AR5(#298h)
  00012B92  904A              mov     XSP, XAR2
  00012B94  9048              mov     XSP, XAR0
  00012B96  ECA1BE            amar    *AR5, XAR3
  00012B99  76004358          mov     #43h, T1
  00012B9D  B46F0200          amar    *+AR3(#200h)
  00012BA1  EC319E005126      amar    *(#word_A24C), XAR1  ; XREF OUT: 0x0000A24C:word_A24C
  00012BA7  B443              amar    *AR2+
  00012BA9  B403              amar    *AR0+
  00012BAB  3D14              || mov #1, T0
  00012BAD  6C00A6DF          call    sub_A6DF  ; XREF OUT: 0x0000A6DF:sub_A6DF
  00012BB1  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00012BB3  3299              abs     AR1
  00012BB5  7C16D099          sub     #16D0h, AR1
  00012BB9  2290              mov     AR1, AC0
  00012BBB  100539            sfts    AC0, #-7
  00012BBE  C002              mov     AC0, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012BC0  9049              mov     XSP, XAR1
  00012BC2  ECA1AE            amar    *AR5, XAR2
  00012BC5  3D25              || mov #2, T1
  00012BC7  EC318E0052A3      amar    *(#word_A546), XAR0  ; XREF OUT: 0x0000A546:word_A546
  00012BCD  B44F01F8          amar    *+AR2(#1F8h)
  00012BD1  B423              amar    *AR1+
  00012BD3  2304              || mov AC0, T0
  00012BD5  08FAFB            call    sub_126D3  ; XREF OUT: 0x000126D3:sub_126D3
  00012BD8  F9020708          mov     IFR0 << #7, AC0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012BDC  2204              mov     AC0, T0
  00012BDE  08F36B            call    sub_11F4C  ; XREF OUT: 0x00011F4C:sub_11F4C
  00012BE1  C402              mov     T0, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012BE3  EC319E00508D      amar    *(#word_A11A), XAR1  ; XREF OUT: 0x0000A11A:word_A11A
  00012BE9  904A              mov     XSP, XAR2
  00012BEB  9048              mov     XSP, XAR0
  00012BED  76005158          mov     #51h, T1
  00012BF1  ECA1BE            amar    *AR5, XAR3
  00012BF4  B46F0245          amar    *+AR3(#245h)
  00012BF8  B443              amar    *AR2+
  00012BFA  B403              amar    *AR0+
  00012BFC  3D14              || mov #1, T0
  00012BFE  6C00A6DF          call    sub_A6DF  ; XREF OUT: 0x0000A6DF:sub_A6DF
  00012C02  D602E6            add     IFR0, T2, AR6  ; XREF OUT: 0x00000002:MMR_IFR0
  00012C05  A931018CB2        mov     *(#word_31964), AR1  ; XREF OUT: 0x00031964:word_31964
  00012C0A  9609              xcc     AR1 == #0
  00012C0C  E63164018CB2      mov     #64h, *(#word_31964)  ; XREF OUT: 0x00031964:word_31964
  00012C12  A631018CB2        mov     *(#word_31964), T2  ; XREF OUT: 0x00031964:word_31964
  00012C17  52E0              mov     AR6, hi(AC0)
  00012C19  76006418          mov     #64h, AC1
  00012C1D  5908              || mpy T2, AC0
  00012C1F  6C01991B          call    sub_1991B  ; XREF OUT: 0x0001991B:sub_1991B
  00012C23  2209              mov     AC0, AR1
  00012C25  762D86B8          mov     #2D86h, AR3
  00012C29  339A              || abs AR1, AR2
  00012C2B  12B4A0            cmp     AR3 < AR2, TC1
  00012C2E  21                || nop
  00012C2F  046451            bcc     loc_12C83, TC1  ; XREF OUT: 0x00012C83:loc_12C83
  00012C32  AA31018CB0        mov     *(#word_31960), AR2  ; XREF OUT: 0x00031960:word_31960
  00012C37  040A5C            bcc     loc_12C96, AR2 == #0  ; XREF OUT: 0x00012C96:loc_12C96
  00012C3A  762D86A8          mov     #2D86h, AR2
  00012C3E  33EB              || abs AR6, AR3
  00012C40  12B8A0            cmp     AR3 >= AR2, TC1
  00012C43  21                || nop
  00012C44  04644F            bcc     loc_12C96, TC1  ; XREF OUT: 0x00012C96:loc_12C96
  00012C47  7600F0B8          mov     #0F0h, AR3
  00012C4B  AA31018CB1        mov     *(#word_31962), AR2  ; XREF OUT: 0x00031962:word_31962
  00012C50  12A4B4            cmpu    AR2 < AR3, TC1
  00012C53  21                || nop
  00012C54  046423            bcc     loc_12C7A, TC1  ; XREF OUT: 0x00012C7A:loc_12C7A
  00012C57  7B0001A6          add     #1, T2, AR2
  00012C5B  CA31018CB2        mov     AR2, *(#word_31964)  ; XREF OUT: 0x00031964:word_31964
  00012C60  760064B8          mov     #64h, AR3
  00012C64  12A4B0            cmp     AR2 < AR3, TC1
  00012C67  21                || nop
  00012C68  9674              xcc     !TC1
  00012C6A  E63100018CB2      mov     #0, *(#word_31964)  ; XREF OUT: 0x00031964:word_31964
  00012C70  9674              xcc     !TC1
  00012C72  E63100018CB0      mov     #0, *(#word_31960)  ; XREF OUT: 0x00031960:word_31960
  00012C78  4A1C              b       loc_12C96  ; XREF OUT: 0x00012C96:loc_12C96
loc_12C7A:
  ; XREF IN: 0x00012C54(Code_Near_Jump)
  00012C7A  F7310001018CB1    add     #1, *(#word_31962)  ; XREF OUT: 0x00031962:word_31962
  00012C81  4A13              b       loc_12C96  ; XREF OUT: 0x00012C96:loc_12C96
loc_12C83:
  ; XREF IN: 0x00012C2F(Code_Near_Jump)
  00012C83  E63101018CB0      mov     #1, *(#word_31960)  ; XREF OUT: 0x00031960:word_31960
  00012C89  E63100018CB1      mov     #0, *(#word_31962)  ; XREF OUT: 0x00031962:word_31962
  00012C8F  F731FFFE018CB2    add     #-2, *(#word_31964)  ; XREF OUT: 0x00031964:word_31964
loc_12C96:
  ; XREF IN: 0x00012C37(Code_Near_Jump), 0x00012C44(Code_Near_Jump), 0x00012C78(Code_Near_Jump), 0x00012C81(Code_Near_Jump)
  00012C96  10053D            sfts    AC0, #-3
  00012C99  C002              mov     AC0, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012C9B  9049              mov     XSP, XAR1
  00012C9D  EC318E0052E6      amar    *(#word_A5CC), XAR0  ; XREF OUT: 0x0000A5CC:word_A5CC
  00012CA3  ECA1AE            amar    *AR5, XAR2
  00012CA6  3D15              || mov #1, T1
  00012CA8  B44F01F4          amar    *+AR2(#1F4h)
  00012CAC  B423              amar    *AR1+
  00012CAE  2304              || mov AC0, T0
  00012CB0  08FA20            call    sub_126D3  ; XREF OUT: 0x000126D3:sub_126D3
  00012CB3  F9020308          mov     IFR0 << #3, AC0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012CB7  C002              mov     AC0, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012CB9  2209              mov     AC0, AR1
  00012CBB  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
loc_12CBD:
  ; XREF IN: 0x00012B50(Code_Near_Jump), 0x00012B59(Code_Near_Jump)
  00012CBD  A000              mov     IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00012CBF  10053D            sfts    AC0, #-3
  00012CC2  C000              mov     AC0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00012CC4  EC31CE018000      amar    *(#word_30000), XAR4  ; XREF OUT: 0x00030000:word_30000
  00012CCA  ED318F004A14      mov     dbl(*(#dword_9428)), XAR0  ; XREF OUT: 0x00009428:dword_9428
  00012CD0  9049              mov     XSP, XAR1
  00012CD2  3C15              mov     #1, T1
  00012CD4  EC81AE            amar    *AR4, XAR2
  00012CD7  2304              || mov AC0, T0
  00012CD9  B44F01E8          amar    *+AR2(#1E8h)
  00012CDD  08F9F3            call    sub_126D3  ; XREF OUT: 0x000126D3:sub_126D3
  00012CE0  F9001308          mov     IER0 << #19, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00012CE4  10052E            sfts    AC0, #-18
  00012CE7  C000              mov     AC0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00012CE9  9049              mov     XSP, XAR1
  00012CEB  ED318F004A16      mov     dbl(*(#dword_942C)), XAR0  ; XREF OUT: 0x0000942C:dword_942C
  00012CF1  EC81AE            amar    *AR4, XAR2
  00012CF4  2304              || mov AC0, T0
  00012CF6  B44F01EC          amar    *+AR2(#1ECh)
  00012CFA  08F9D6            call    sub_126D3  ; XREF OUT: 0x000126D3:sub_126D3
  00012CFD  A531004A1A        mov     *(#word_9434), T1  ; XREF OUT: 0x00009434:word_9434
  00012D02  F9000208          mov     IER0 << #2, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00012D06  2204              mov     AC0, T0
  00012D08  08F241            call    sub_11F4C  ; XREF OUT: 0x00011F4C:sub_11F4C
  00012D0B  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00012D0D  A931004A24        mov     *(#word_9448), AR1  ; XREF OUT: 0x00009448:word_9448
  00012D12  C700              mov     T3, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00012D14  9E19              || xcc AR1 != #0
  00012D16  AA31004A1C        mov     *(#word_9438), AR2  ; XREF OUT: 0x00009438:word_9438
  00012D1B  041A30            bcc     loc_12D4E, AR2 != #0  ; XREF OUT: 0x00012D4E:loc_12D4E
  00012D1E  AA31004A20        mov     *(#word_9440), AR2  ; XREF OUT: 0x00009440:word_9440
  00012D23  040A28            bcc     loc_12D4E, AR2 == #0  ; XREF OUT: 0x00012D4E:loc_12D4E
  00012D26  AA31004A22        mov     *(#word_9444), AR2  ; XREF OUT: 0x00009444:word_9444
  00012D2B  040A20            bcc     loc_12D4E, AR2 == #0  ; XREF OUT: 0x00012D4E:loc_12D4E
  00012D2E  AA31004A1F        mov     *(#word_943E), AR2  ; XREF OUT: 0x0000943E:word_943E
  00012D33  041A18            bcc     loc_12D4E, AR2 != #0  ; XREF OUT: 0x00012D4E:loc_12D4E
  00012D36  AA31004A19        mov     *(#word_9432), AR2  ; XREF OUT: 0x00009432:word_9432
  00012D3B  A700              mov     IER0, T3  ; XREF OUT: 0x00000000:MMR_IER0
  00012D3D  9E8A              xccpart AR2 == #0
  00012D3F  DA3199004A1D      or      *(#word_943A), AR1, AR1  ; XREF OUT: 0x0000943A:word_943A
  00012D45  3C07              mov     #0, T3
  00012D47  9E99              xccpart AR1 != #0
  00012D49  2274              mov     T3, T0
  00012D4B  08F44F            call    sub_1219D  ; XREF OUT: 0x0001219D:sub_1219D
loc_12D4E:
  ; XREF IN: 0x00012D1B(Code_Near_Jump), 0x00012D23(Code_Near_Jump), 0x00012D2B(Code_Near_Jump), 0x00012D33(Code_Near_Jump)
  00012D4E  A400              mov     IER0, T0  ; XREF OUT: 0x00000000:MMR_IER0
  00012D50  4E03              aadd    #3, SP
  00012D52  50E4              popboth XAR6
  00012D54  50D4              popboth XAR5
  00012D56  5072              pop     T3
  00012D58  5062              pop     T2
  00012D5A  4804              ret
