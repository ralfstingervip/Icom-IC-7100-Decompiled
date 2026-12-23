; ============================================================================
; Function: sub_10CDC
; Address:  0x00010CDC - 0x000115A1 (size=2245 bytes, chunks=1)
; Callers (1):
;   <- 0x00015AC0 (sub_15A70) [Code_Near_Call]
; Callees (4):
;   -> 0x0001010E (sub_1010E) [Code_Near_Call]
;   -> 0x00010C58 (sub_10C58) [Code_Near_Call]
;   -> 0x00013392 (sub_13392) [Code_Near_Call]
;   -> 0x00010C6A (sub_10C6A) [Code_Near_Call]
; ============================================================================

sub_10CDC:
  ; XREF IN: 0x00015AC0(Code_Near_Call)
  00010CDC  5066              psh     T2
  00010CDE  50D5              pshboth XAR5
  00010CE0  20                nop
  00010CE1  20                nop
  00010CE2  4EFF              aadd    #-1, SP
  00010CE4  EC01DE            amar    *AR0, XAR5
  00010CE7  180144            and     #1, T0, T0
  00010CEA  ED3118004734      mov     dbl(*(#dword_8E68)), AC1  ; XREF OUT: 0x00008E68:dword_8E68
  00010CF0  7DFFFF24          and     #0FFFFh, T0, AC2
  00010CF4  5010              sftl    AC1, #1
  00010CF6  2412              add     AC1, AC2
  00010CF8  EB3128004734      mov     AC2, dbl(*(#dword_8E68))  ; XREF OUT: 0x00008E68:dword_8E68
  00010CFE  E631000047A3      mov     #0, *(#word_8F46)  ; XREF OUT: 0x00008F46:word_8F46
  00010D04  76001898          mov     #18h, AR1
  00010D08  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00010D0D  1294A0            cmp     AR1 < AR2, TC1
  00010D10  21                || nop
  00010D11  04642F            bcc     loc_10D43, TC1  ; XREF OUT: 0x00010D43:loc_10D43
  00010D14  12A090            cmp     AR2 == AR1, TC1
  00010D17  21                || nop
  00010D18  6D640113          bcc     loc_10E2F, TC1  ; XREF OUT: 0x00010E2F:loc_10E2F
  00010D1C  76001598          mov     #15h, AR1
  00010D20  12A094            cmpu    AR2 == AR1, TC1
  00010D23  21                || nop
  00010D24  6D640515          bcc     loc_1123D, TC1  ; XREF OUT: 0x0001123D:loc_1123D
  00010D28  76001698          mov     #16h, AR1
  00010D2C  12A094            cmpu    AR2 == AR1, TC1
  00010D2F  21                || nop
  00010D30  6D6403DA          bcc     loc_1110E, TC1  ; XREF OUT: 0x0001110E:loc_1110E
  00010D34  76001798          mov     #17h, AR1
  00010D38  12A094            cmpu    AR2 == AR1, TC1
  00010D3B  21                || nop
  00010D3C  6D64024A          bcc     loc_10F8A, TC1  ; XREF OUT: 0x00010F8A:loc_10F8A
  00010D40  0605F5            b       loc_11338  ; XREF OUT: 0x00011338:loc_11338
loc_10D43:
  ; XREF IN: 0x00010D11(Code_Near_Jump)
  00010D43  76001998          mov     #19h, AR1
  00010D47  12A094            cmpu    AR2 == AR1, TC1
  00010D4A  21                || nop
  00010D4B  6D64009B          bcc     loc_10DEA, TC1  ; XREF OUT: 0x00010DEA:loc_10DEA
  00010D4F  76001A98          mov     #1Ah, AR1
  00010D53  12A094            cmpu    AR2 == AR1, TC1
  00010D56  21                || nop
  00010D57  6D7405DD          bcc     loc_11338, !TC1  ; XREF OUT: 0x00011338:loc_11338
  00010D5B  EC318E00479A      amar    *(#word_8F34), XAR0  ; XREF OUT: 0x00008F34:word_8F34
  00010D61  08F3AA            call    sub_1010E  ; XREF OUT: 0x0001010E:sub_1010E
  00010D64  2240              mov     T0, AC0
  00010D66  A13100473D        mov     *(#word_8E7A), AC1  ; XREF OUT: 0x00008E7A:word_8E7A
  00010D6B  7600FE91          bfxtr   #0FEh, AC1, AR1
  00010D6F  100707            sftl    AC0, #7
  00010D72  2490              add     AR1, AC0
  00010D74  18FF90            and     #0FFh, AC0, AR1
  00010D77  AA3100473E        mov     *(#word_8E7C), AR2  ; XREF OUT: 0x00008E7C:word_8E7C
  00010D7C  401A              add     #1, AR2
  00010D7E  CA3100473E        mov     AR2, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00010D83  3C8B              mov     #8, AR3
  00010D85  12ACB4            cmpu    AR2 != AR3, TC1
  00010D88  21                || nop
  00010D89  046451            bcc     loc_10DDD, TC1  ; XREF OUT: 0x00010DDD:loc_10DDD
  00010D8C  E6310000473E      mov     #0, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00010D92  AA3100473F        mov     *(#word_8E7E), AR2  ; XREF OUT: 0x00008E7E:word_8E7E
  00010D97  7A00000A          mov     #0 << #16, AC0
  00010D9B  7DFFFF1A          and     #0FFFFh, AR2, AC1
  00010D9F  7E472800          or      #4728h, AC0, AC0
  00010DA3  2410              add     AC1, AC0
  00010DA5  900B              mov     AC0, XAR3
  00010DA7  C961              mov     AR1, *AR3
  00010DA9  7B00019A          add     #1, AR2, AR1
  00010DAD  C93100473F        mov     AR1, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00010DB2  E6310000473D      mov     #0, *(#word_8E7A)  ; XREF OUT: 0x00008E7A:word_8E7A
  00010DB8  3CCA              mov     #0Ch, AR2
  00010DBA  1290A4            cmpu    AR1 == AR2, TC1
  00010DBD  21                || nop
  00010DBE  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00010DC3  9664              xcc     TC1
  00010DC5  E631030047A5      mov     #3, *(#word_8F4A)  ; XREF OUT: 0x00008F4A:word_8F4A
  00010DCB  9664              xcc     TC1
  00010DCD  E6310000473F      mov     #0, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00010DD3  9664              xcc     TC1
  00010DD5  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00010DDA  06055B            b       loc_11338  ; XREF OUT: 0x00011338:loc_11338
loc_10DDD:
  ; XREF IN: 0x00010D89(Code_Near_Jump)
  00010DDD  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00010DE2  C93100473D        mov     AR1, *(#word_8E7A)  ; XREF OUT: 0x00008E7A:word_8E7A
  00010DE7  06054E            b       loc_11338  ; XREF OUT: 0x00011338:loc_11338
loc_10DEA:
  ; XREF IN: 0x00010D4B(Code_Near_Jump)
  00010DEA  F7310001004741    add     #1, *(#word_8E82)  ; XREF OUT: 0x00008E82:word_8E82
  00010DF1  A93100473E        mov     *(#word_8E7C), AR1  ; XREF OUT: 0x00008E7C:word_8E7C
  00010DF6  4019              add     #1, AR1
  00010DF8  C93100473E        mov     AR1, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00010DFD  760018B8          mov     #18h, AR3
  00010E01  129CB4            cmpu    AR1 != AR3, TC1
  00010E04  21                || nop
  00010E05  6D64052F          bcc     loc_11338, TC1  ; XREF OUT: 0x00011338:loc_11338
  00010E09  E6310000473E      mov     #0, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00010E0F  E6310000473F      mov     #0, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00010E15  F7310001004744    add     #1, *(#word_8E88)  ; XREF OUT: 0x00008E88:word_8E88
  00010E1C  E6310000479C      mov     #0, *(#word_8F38)  ; XREF OUT: 0x00008F38:word_8F38
  00010E22  760017A8          mov     #17h, AR2
  00010E26  E6311700479F      mov     #17h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  00010E2C  06058A            b       loc_113B9  ; XREF OUT: 0x000113B9:loc_113B9
loc_10E2F:
  ; XREF IN: 0x00010D18(Code_Near_Jump)
  00010E2F  EC318E00479A      amar    *(#word_8F34), XAR0  ; XREF OUT: 0x00008F34:word_8F34
  00010E35  08F2D6            call    sub_1010E  ; XREF OUT: 0x0001010E:sub_1010E
  00010E38  2240              mov     T0, AC0
  00010E3A  A13100473D        mov     *(#word_8E7A), AC1  ; XREF OUT: 0x00008E7A:word_8E7A
  00010E3F  7600FE91          bfxtr   #0FEh, AC1, AR1
  00010E43  100707            sftl    AC0, #7
  00010E46  2490              add     AR1, AC0
  00010E48  18FF90            and     #0FFh, AC0, AR1
  00010E4B  229A              mov     AR1, AR2
  00010E4D  F7310001004741    add     #1, *(#word_8E82)  ; XREF OUT: 0x00008E82:word_8E82
  00010E54  AB3100473E        mov     *(#word_8E7C), AR3  ; XREF OUT: 0x00008E7C:word_8E7C
  00010E59  401B              add     #1, AR3
  00010E5B  CB3100473E        mov     AR3, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00010E60  3C8C              mov     #8, AR4
  00010E62  12BCC4            cmpu    AR3 != AR4, TC1
  00010E65  21                || nop
  00010E66  6D640113          bcc     loc_10F7D, TC1  ; XREF OUT: 0x00010F7D:loc_10F7D
  00010E6A  E6310000473E      mov     #0, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00010E70  A531004740        mov     *(#word_8E80), T1  ; XREF OUT: 0x00008E80:word_8E80
  00010E75  EC0058            btst    @0, T1, TC1
  00010E78  9674              xcc     !TC1
  00010E7A  AC3100473F        mov     *(#word_8E7E), AR4  ; XREF OUT: 0x00008E7E:word_8E7E
  00010E7F  7B0003AC          add     #3, AR4, AR2
  00010E83  9664              xcc     TC1
  00010E85  AC3100473F        mov     *(#word_8E7E), AR4  ; XREF OUT: 0x00008E7E:word_8E7E
  00010E8A  22CA              mov     AR4, AR2
  00010E8C  9EE4              xccpart TC1
  00010E8E  EC31BE0045AE      amar    *(#word_8B5C), XAR3  ; XREF OUT: 0x00008B5C:word_8B5C
  00010E94  90B0              mov     XAR3, AC0
  00010E96  22A1              mov     AR2, AC1
  00010E98  7B017F11          add     #17Fh, AC1
  00010E9C  2410              add     AC1, AC0
  00010E9E  900A              mov     AC0, XAR2
  00010EA0  C941              mov     AR1, *AR2
  00010EA2  401C              add     #1, AR4
  00010EA4  CC3100473F        mov     AR4, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00010EA9  E6310000473D      mov     #0, *(#word_8E7A)  ; XREF OUT: 0x00008E7A:word_8E7A
  00010EAF  3C39              mov     #3, AR1
  00010EB1  12CC94            cmpu    AR4 != AR1, TC1
  00010EB4  21                || nop
  00010EB5  6D6400BC          bcc     loc_10F75, TC1  ; XREF OUT: 0x00010F75:loc_10F75
  00010EB9  EC0058            btst    @0, T1, TC1
  00010EBC  046456            bcc     loc_10F15, TC1  ; XREF OUT: 0x00010F15:loc_10F15
  00010EBF  B46F0181          amar    *+AR3(#181h)
  00010EC3  160029            mov     #2, BRC0
  00010EC6  EC31AE805321      amar    *(#805321h), XAR2  ; XREF OUT: 0x0100A642
  00010ECC  0E000F            rptb    loc_10EDE  ; XREF OUT: 0x00010EDE:loc_10EDE
  00010ECF  AC4F0001          mov     *+AR2(#1), AR4
  00010ED3  A96F0001          mov     *+AR3(#1), AR1
  00010ED7  129CC0            cmp     AR1 != AR4, TC1
  00010EDA  21                || nop
  00010EDB  04642E            bcc     loc_10F0C, TC1  ; XREF OUT: 0x00010F0C:loc_10F0C
loc_10EDE:
  ; XREF IN: 0x00010ECC(Data_Informational)
  00010EDE  20                nop
  00010EDF  129CC0            cmp     AR1 != AR4, TC1
  00010EE2  21                || nop
  00010EE3  046426            bcc     loc_10F0C, TC1  ; XREF OUT: 0x00010F0C:loc_10F0C
  00010EE6  F03100020047A6    cmp     *(#word_8F4C) == #2, TC1  ; XREF OUT: 0x00008F4C:word_8F4C
  00010EED  04741C            bcc     loc_10F0C, !TC1  ; XREF OUT: 0x00010F0C:loc_10F0C
  00010EF0  E631010047A6      mov     #1, *(#word_8F4C)  ; XREF OUT: 0x00008F4C:word_8F4C
  00010EF6  EC31BE0045AE      amar    *(#word_8B5C), XAR3  ; XREF OUT: 0x00008B5C:word_8B5C
  00010EFC  FB6D00800182      mov     #80h, *AR3(#182h)
  00010F02  E66D000183        mov     #0, *AR3(#183h)
  00010F07  E66D000184        mov     #0, *AR3(#184h)
loc_10F0C:
  ; XREF IN: 0x00010EDB(Code_Near_Jump), 0x00010EE3(Code_Near_Jump), 0x00010EED(Code_Near_Jump)
  00010F0C  E631010047A5      mov     #1, *(#word_8F4A)  ; XREF OUT: 0x00008F4A:word_8F4A
  00010F12  06004D            b       loc_10F62  ; XREF OUT: 0x00010F62:loc_10F62
loc_10F15:
  ; XREF IN: 0x00010EBC(Code_Near_Jump)
  00010F15  B46F017E          amar    *+AR3(#17Eh)
  00010F19  160029            mov     #2, BRC0
  00010F1C  EC31AE805321      amar    *(#805321h), XAR2  ; XREF OUT: 0x0100A642
  00010F22  0E000F            rptb    loc_10F34  ; XREF OUT: 0x00010F34:loc_10F34
  00010F25  AC4F0001          mov     *+AR2(#1), AR4
  00010F29  A96F0001          mov     *+AR3(#1), AR1
  00010F2D  129CC0            cmp     AR1 != AR4, TC1
  00010F30  21                || nop
  00010F31  04642E            bcc     loc_10F62, TC1  ; XREF OUT: 0x00010F62:loc_10F62
loc_10F34:
  ; XREF IN: 0x00010F22(Data_Informational)
  00010F34  20                nop
  00010F35  129CC0            cmp     AR1 != AR4, TC1
  00010F38  21                || nop
  00010F39  046426            bcc     loc_10F62, TC1  ; XREF OUT: 0x00010F62:loc_10F62
  00010F3C  F03100020047A6    cmp     *(#word_8F4C) == #2, TC1  ; XREF OUT: 0x00008F4C:word_8F4C
  00010F43  04741C            bcc     loc_10F62, !TC1  ; XREF OUT: 0x00010F62:loc_10F62
  00010F46  E631010047A6      mov     #1, *(#word_8F4C)  ; XREF OUT: 0x00008F4C:word_8F4C
  00010F4C  EC31BE0045AE      amar    *(#word_8B5C), XAR3  ; XREF OUT: 0x00008B5C:word_8B5C
  00010F52  E66D31017F        mov     #31h, *AR3(#17Fh)
  00010F57  FB6D00800180      mov     #80h, *AR3(#180h)
  00010F5D  E66D000181        mov     #0, *AR3(#181h)
loc_10F62:
  ; XREF IN: 0x00010F12(Code_Near_Jump), 0x00010F31(Code_Near_Jump), 0x00010F39(Code_Near_Jump), 0x00010F43(Code_Near_Jump)
  00010F62  E6310000473F      mov     #0, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00010F68  760017A8          mov     #17h, AR2
  00010F6C  E6311700479F      mov     #17h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  00010F72  060444            b       loc_113B9  ; XREF OUT: 0x000113B9:loc_113B9
loc_10F75:
  ; XREF IN: 0x00010EB5(Code_Near_Jump)
  00010F75  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00010F7A  0603BB            b       loc_11338  ; XREF OUT: 0x00011338:loc_11338
loc_10F7D:
  ; XREF IN: 0x00010E66(Code_Near_Jump)
  00010F7D  CA3100473D        mov     AR2, *(#word_8E7A)  ; XREF OUT: 0x00008E7A:word_8E7A
  00010F82  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00010F87  0603AE            b       loc_11338  ; XREF OUT: 0x00011338:loc_11338
loc_10F8A:
  ; XREF IN: 0x00010D3C(Code_Near_Jump)
  00010F8A  2240              mov     T0, AC0
  00010F8C  E631010047A3      mov     #1, *(#word_8F46)  ; XREF OUT: 0x00008F46:word_8F46
  00010F92  3C89              mov     #8, AR1
  00010F94  AB3100473E        mov     *(#word_8E7C), AR3  ; XREF OUT: 0x00008E7C:word_8E7C
  00010F99  12B494            cmpu    AR3 < AR1, TC1
  00010F9C  21                || nop
  00010F9D  046430            bcc     loc_10FD0, TC1  ; XREF OUT: 0x00010FD0:loc_10FD0
  00010FA0  AC3100473F        mov     *(#word_8E7E), AR4  ; XREF OUT: 0x00008E7E:word_8E7E
  00010FA5  22C1              mov     AR4, AC1
  00010FA7  105704            sftl    AC1, #4
  00010FAA  26B1              sub     AR3, AC1
  00010FAC  7B001791          add     #17h, AC1, AR1
  00010FB0  C9310047A4        mov     AR1, *(#word_8F48)  ; XREF OUT: 0x00008F48:word_8F48
  00010FB5  A13100473D        mov     *(#word_8E7A), AC1  ; XREF OUT: 0x00008E7A:word_8E7A
  00010FBA  7600FE91          bfxtr   #0FEh, AC1, AR1
  00010FBE  100707            sftl    AC0, #7
  00010FC1  2490              add     AR1, AC0
  00010FC3  18FF50            and     #0FFh, AC0, T1
  00010FC6  7DFF0091          and     #0FF00h, AC1, AR1
  00010FCA  2A95              or      AR1, T1
  00010FCC  2259              mov     T1, AR1
  00010FCE  4A2C              b       loc_10FFC  ; XREF OUT: 0x00010FFC:loc_10FFC
loc_10FD0:
  ; XREF IN: 0x00010F9D(Code_Near_Jump)
  00010FD0  AC3100473F        mov     *(#word_8E7E), AR4  ; XREF OUT: 0x00008E7E:word_8E7E
  00010FD5  22C1              mov     AR4, AC1
  00010FD7  105704            sftl    AC1, #4
  00010FDA  26B1              sub     AR3, AC1
  00010FDC  4071              add     #7, AC1
  00010FDE  C1310047A4        mov     AC1, *(#word_8F48)  ; XREF OUT: 0x00008F48:word_8F48
  00010FE3  A13100473D        mov     *(#word_8E7A), AC1  ; XREF OUT: 0x00008E7A:word_8E7A
  00010FE8  76FFFE91          bfxtr   #0FFFEh, AC1, AR1
  00010FEC  10070F            sftl    AC0, #15
  00010FEF  2490              add     AR1, AC0
  00010FF1  7DFF0050          and     #0FF00h, AC0, T1
  00010FF5  18FF91            and     #0FFh, AC1, AR1
  00010FF8  2A95              or      AR1, T1
  00010FFA  2259              mov     T1, AR1
loc_10FFC:
  ; XREF IN: 0x00010FCE(Code_Near_Jump)
  00010FFC  F7310001004741    add     #1, *(#word_8E82)  ; XREF OUT: 0x00008E82:word_8E82
  00011003  401B              add     #1, AR3
  00011005  CB3100473E        mov     AR3, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  0001100A  76001068          mov     #10h, T2
  0001100E  12B064            cmpu    AR3 == T2, TC1
  00011011  21                || nop
  00011012  6D6400CD          bcc     loc_110E3, TC1  ; XREF OUT: 0x000110E3:loc_110E3
  00011016  3C86              mov     #8, T2
  00011018  12BC64            cmpu    AR3 != T2, TC1
  0001101B  21                || nop
  0001101C  6D6400E6          bcc     loc_11106, TC1  ; XREF OUT: 0x00011106:loc_11106
  00011020  22CB              mov     AR4, AR3
  00011022  3D46              || mov #4, T2
  00011024  12B064            cmpu    AR3 == T2, TC1
  00011027  21                || nop
  00011028  9674              xcc     !TC1
  0001102A  C53100473D        mov     T1, *(#word_8E7A)  ; XREF OUT: 0x00008E7A:word_8E7A
  0001102F  6D740305          bcc     loc_11338, !TC1  ; XREF OUT: 0x00011338:loc_11338
  00011033  EC31BE0045AE      amar    *(#word_8B5C), XAR3  ; XREF OUT: 0x00008B5C:word_8B5C
  00011039  7DFF0009          and     #0FF00h, AR1, AC0
  0001103D  EC61AE            amar    *AR3, XAR2
  00011040  B44F017E          amar    *+AR2(#17Eh)
  00011044  C041              mov     AC0, *AR2
  00011046  E6310000473D      mov     #0, *(#word_8E7A)  ; XREF OUT: 0x00008E7A:word_8E7A
  0001104C  EC31AE0052E1      amar    *(#word_A5C2), XAR2  ; XREF OUT: 0x0000A5C2:word_A5C2
  00011052  B46F017A          amar    *+AR3(#17Ah)
  00011056  3C06              mov     #0, T2
  00011058  160049            mov     #4, BRC0
  0001105B  0E0011            rptb    loc_11071  ; XREF OUT: 0x00011071:loc_11071
  0001105E  3F49              || mov #-4, AR1
  00011060  8A6105AC          mov     *AR3, T1
  00011064  125CC4            cmpu    T1 != AR4, TC1
  00011067  21                || nop
  00011068  046411            bcc     loc_1107C, TC1  ; XREF OUT: 0x0001107C:loc_1107C
  0001106B  3C26              mov     #2, T2
  0001106D  9E89              xccpart AR1 == #0
  0001106F  B443              amar    *AR2+
loc_11071:
  ; XREF IN: 0x0001105B(Data_Informational)
  00011071  B463              amar    *AR3+
  00011073  4119              || add #1, AR1
  00011075  C6310047A6        mov     T2, *(#word_8F4C)  ; XREF OUT: 0x00008F4C:word_8F4C
  0001107A  4A05              b       loc_11081  ; XREF OUT: 0x00011081:loc_11081
loc_1107C:
  ; XREF IN: 0x00011068(Code_Near_Jump)
  0001107C  C6310047A6        mov     T2, *(#word_8F4C)  ; XREF OUT: 0x00008F4C:word_8F4C
loc_11081:
  ; XREF IN: 0x0001107A(Code_Near_Jump)
  00011081  E631030047A3      mov     #3, *(#word_8F46)  ; XREF OUT: 0x00008F46:word_8F46
  00011087  E6310000473E      mov     #0, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  0001108D  E6310000473F      mov     #0, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00011093  E631020047A0      mov     #2, *(#word_8F40)  ; XREF OUT: 0x00008F40:word_8F40
  00011099  A931004740        mov     *(#word_8E80), AR1  ; XREF OUT: 0x00008E80:word_8E80
  0001109E  760015A8          mov     #15h, AR2
  000110A2  4019              add     #1, AR1
  000110A4  1290A4            cmpu    AR1 == AR2, TC1
  000110A7  21                || nop
  000110A8  04641F            bcc     loc_110CA, TC1  ; XREF OUT: 0x000110CA:loc_110CA
  000110AB  C931004740        mov     AR1, *(#word_8E80)  ; XREF OUT: 0x00008E80:word_8E80
  000110B0  FB3100FF00479A    mov     #0FFh, *(#word_8F34)  ; XREF OUT: 0x00008F34:word_8F34
  000110B7  E6310000473F      mov     #0, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  000110BD  760018A8          mov     #18h, AR2
  000110C1  E6311800479F      mov     #18h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  000110C7  0602E3            b       loc_113AD  ; XREF OUT: 0x000113AD:loc_113AD
loc_110CA:
  ; XREF IN: 0x000110A8(Code_Near_Jump)
  000110CA  E63100004740      mov     #0, *(#word_8E80)  ; XREF OUT: 0x00008E80:word_8E80
  000110D0  E63100004741      mov     #0, *(#word_8E82)  ; XREF OUT: 0x00008E82:word_8E82
  000110D6  760019A8          mov     #19h, AR2
  000110DA  E6311900479F      mov     #19h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  000110E0  0602BE            b       loc_113A1  ; XREF OUT: 0x000113A1:loc_113A1
loc_110E3:
  ; XREF IN: 0x00011012(Code_Near_Jump)
  000110E3  E6310000473E      mov     #0, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  000110E9  22CB              mov     AR4, AR3
  000110EB  7A00000A          mov     #0 << #16, AC0
  000110EF  7DFFFF1B          and     #0FFFFh, AR3, AC1
  000110F3  7E472800          or      #4728h, AC0, AC0
  000110F7  2410              add     AC1, AC0
  000110F9  900B              mov     AC0, XAR3
  000110FB  C961              mov     AR1, *AR3
  000110FD  401C              add     #1, AR4
  000110FF  CC3100473F        mov     AR4, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00011104  3C05              mov     #0, T1
loc_11106:
  ; XREF IN: 0x0001101C(Code_Near_Jump)
  00011106  C53100473D        mov     T1, *(#word_8E7A)  ; XREF OUT: 0x00008E7A:word_8E7A
  0001110B  06022A            b       loc_11338  ; XREF OUT: 0x00011338:loc_11338
loc_1110E:
  ; XREF IN: 0x00010D30(Code_Near_Jump)
  0001110E  EC31BE004745      amar    *(#word_8E8A), XAR3  ; XREF OUT: 0x00008E8A:word_8E8A
  00011114  EC618E            amar    *AR3, XAR0
  00011117  145484            aadd    #54h, AR0
  0001111A  08EFF1            call    sub_1010E  ; XREF OUT: 0x0001010E:sub_1010E
  0001111D  041432            bcc     loc_11152, T0 != #0  ; XREF OUT: 0x00011152:loc_11152
  00011120  AC3100473F        mov     *(#word_8E7E), AR4  ; XREF OUT: 0x00008E7E:word_8E7E
  00011125  90B0              mov     XAR3, AC0
  00011127  A93100473E        mov     *(#word_8E7C), AR1  ; XREF OUT: 0x00008E7C:word_8E7C
  0001112C  7DFFFF1C          and     #0FFFFh, AR4, AC1
  00011130  2410              add     AC1, AC0
  00011132  900B              mov     AC0, XAR3
  00011134  7DFFFF19          and     #0FFFFh, AR1, AC1
  00011138  7A00000A          mov     #0 << #16, AC0
  0001113C  7E52C100          or      #52C1h, AC0, AC0
  00011140  2410              add     AC1, AC0
  00011142  900A              mov     AC0, XAR2
  00011144  AA41              mov     *AR2, AR2
  00011146  36AA              not     AR2
  00011148  D961AA            and     *AR3, AR2, AR2
  0001114B  18FF0A            and     #0FFh, AR2, AC0
  0001114E  C061              mov     AC0, *AR3
  00011150  4A2B              b       loc_1117D  ; XREF OUT: 0x0001117D:loc_1117D
loc_11152:
  ; XREF IN: 0x0001111D(Code_Near_Jump)
  00011152  AC3100473F        mov     *(#word_8E7E), AR4  ; XREF OUT: 0x00008E7E:word_8E7E
  00011157  90B0              mov     XAR3, AC0
  00011159  A93100473E        mov     *(#word_8E7C), AR1  ; XREF OUT: 0x00008E7C:word_8E7C
  0001115E  7DFFFF1C          and     #0FFFFh, AR4, AC1
  00011162  2410              add     AC1, AC0
  00011164  900B              mov     AC0, XAR3
  00011166  7DFFFF19          and     #0FFFFh, AR1, AC1
  0001116A  7A00000A          mov     #0 << #16, AC0
  0001116E  7E52C100          or      #52C1h, AC0, AC0
  00011172  2410              add     AC1, AC0
  00011174  900A              mov     AC0, XAR2
  00011176  AA41              mov     *AR2, AR2
  00011178  DA61AA            or      *AR3, AR2, AR2
  0001117B  CA61              mov     AR2, *AR3
loc_1117D:
  ; XREF IN: 0x00011150(Code_Near_Jump)
  0001117D  403C              add     #3, AR4
  0001117F  CC3100473F        mov     AR4, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00011184  760052A8          mov     #52h, AR2
  00011188  12C0A4            cmpu    AR4 == AR2, TC1
  0001118B  21                || nop
  0001118C  04647C            bcc     loc_1120B, TC1  ; XREF OUT: 0x0001120B:loc_1120B
  0001118F  760053A8          mov     #53h, AR2
  00011193  12CCA4            cmpu    AR4 != AR2, TC1
  00011196  21                || nop
  00011197  046469            bcc     loc_11203, TC1  ; XREF OUT: 0x00011203:loc_11203
  0001119A  E6310200473F      mov     #2, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  000111A0  4019              add     #1, AR1
  000111A2  C93100473E        mov     AR1, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  000111A7  3C8A              mov     #8, AR2
  000111A9  129CA4            cmpu    AR1 != AR2, TC1
  000111AC  21                || nop
  000111AD  04644B            bcc     loc_111FB, TC1  ; XREF OUT: 0x000111FB:loc_111FB
  000111B0  E6310000473E      mov     #0, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  000111B6  E6310000473F      mov     #0, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  000111BC  E631030047A1      mov     #3, *(#word_8F42)  ; XREF OUT: 0x00008F42:word_8F42
  000111C2  E631010047A2      mov     #1, *(#word_8F44)  ; XREF OUT: 0x00008F44:word_8F44
  000111C8  A93100479E        mov     *(#word_8F3C), AR1  ; XREF OUT: 0x00008F3C:word_8F3C
  000111CD  9609              xcc     AR1 == #0
  000111CF  E63114004740      mov     #14h, *(#word_8E80)  ; XREF OUT: 0x00008E80:word_8E80
  000111D5  760017A8          mov     #17h, AR2
  000111D9  9E89              xccpart AR1 == #0
  000111DB  9609              xcc     AR1 == #0
  000111DD  E6311700479F      mov     #17h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  000111E3  6D0901D2          bcc     loc_113B9, AR1 == #0  ; XREF OUT: 0x000113B9:loc_113B9
  000111E7  FB3100FF00479A    mov     #0FFh, *(#word_8F34)  ; XREF OUT: 0x00008F34:word_8F34
  000111EE  76001AA8          mov     #1Ah, AR2
  000111F2  E6311A00479F      mov     #1Ah, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  000111F8  06016A            b       loc_11365  ; XREF OUT: 0x00011365:loc_11365
loc_111FB:
  ; XREF IN: 0x000111AD(Code_Near_Jump)
  000111FB  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00011200  060135            b       loc_11338  ; XREF OUT: 0x00011338:loc_11338
loc_11203:
  ; XREF IN: 0x00011197(Code_Near_Jump)
  00011203  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00011208  06012D            b       loc_11338  ; XREF OUT: 0x00011338:loc_11338
loc_1120B:
  ; XREF IN: 0x0001118C(Code_Near_Jump)
  0001120B  E6310100473F      mov     #1, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00011211  4019              add     #1, AR1
  00011213  C93100473E        mov     AR1, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00011218  3C8A              mov     #8, AR2
  0001121A  1290A4            cmpu    AR1 == AR2, TC1
  0001121D  21                || nop
  0001121E  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00011223  9664              xcc     TC1
  00011225  E6310200473F      mov     #2, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  0001122B  9664              xcc     TC1
  0001122D  E6310000473E      mov     #0, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00011233  9664              xcc     TC1
  00011235  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  0001123A  0600FB            b       loc_11338  ; XREF OUT: 0x00011338:loc_11338
loc_1123D:
  ; XREF IN: 0x00010D24(Code_Near_Jump)
  0001123D  EC31BE004745      amar    *(#word_8E8A), XAR3  ; XREF OUT: 0x00008E8A:word_8E8A
  00011243  EC618E            amar    *AR3, XAR0
  00011246  145484            aadd    #54h, AR0
  00011249  08EEC2            call    sub_1010E  ; XREF OUT: 0x0001010E:sub_1010E
  0001124C  041432            bcc     loc_11281, T0 != #0  ; XREF OUT: 0x00011281:loc_11281
  0001124F  AC3100473F        mov     *(#word_8E7E), AR4  ; XREF OUT: 0x00008E7E:word_8E7E
  00011254  90B0              mov     XAR3, AC0
  00011256  A93100473E        mov     *(#word_8E7C), AR1  ; XREF OUT: 0x00008E7C:word_8E7C
  0001125B  7DFFFF1C          and     #0FFFFh, AR4, AC1
  0001125F  2410              add     AC1, AC0
  00011261  900B              mov     AC0, XAR3
  00011263  7DFFFF19          and     #0FFFFh, AR1, AC1
  00011267  7A00000A          mov     #0 << #16, AC0
  0001126B  7E52C100          or      #52C1h, AC0, AC0
  0001126F  2410              add     AC1, AC0
  00011271  900A              mov     AC0, XAR2
  00011273  AA41              mov     *AR2, AR2
  00011275  36AA              not     AR2
  00011277  D961AA            and     *AR3, AR2, AR2
  0001127A  18FF0A            and     #0FFh, AR2, AC0
  0001127D  C061              mov     AC0, *AR3
  0001127F  4A2B              b       loc_112AC  ; XREF OUT: 0x000112AC:loc_112AC
loc_11281:
  ; XREF IN: 0x0001124C(Code_Near_Jump)
  00011281  AC3100473F        mov     *(#word_8E7E), AR4  ; XREF OUT: 0x00008E7E:word_8E7E
  00011286  90B0              mov     XAR3, AC0
  00011288  A93100473E        mov     *(#word_8E7C), AR1  ; XREF OUT: 0x00008E7C:word_8E7C
  0001128D  7DFFFF1C          and     #0FFFFh, AR4, AC1
  00011291  2410              add     AC1, AC0
  00011293  900B              mov     AC0, XAR3
  00011295  7DFFFF19          and     #0FFFFh, AR1, AC1
  00011299  7A00000A          mov     #0 << #16, AC0
  0001129D  7E52C100          or      #52C1h, AC0, AC0
  000112A1  2410              add     AC1, AC0
  000112A3  900A              mov     AC0, XAR2
  000112A5  AA41              mov     *AR2, AR2
  000112A7  DA61AA            or      *AR3, AR2, AR2
  000112AA  CA61              mov     AR2, *AR3
loc_112AC:
  ; XREF IN: 0x0001127F(Code_Near_Jump)
  000112AC  403C              add     #3, AR4
  000112AE  CC3100473F        mov     AR4, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  000112B3  760054A8          mov     #54h, AR2
  000112B7  12C0A4            cmpu    AR4 == AR2, TC1
  000112BA  21                || nop
  000112BB  04644B            bcc     loc_11309, TC1  ; XREF OUT: 0x00011309:loc_11309
  000112BE  760055A8          mov     #55h, AR2
  000112C2  12CCA4            cmpu    AR4 != AR2, TC1
  000112C5  21                || nop
  000112C6  046439            bcc     loc_11302, TC1  ; XREF OUT: 0x00011302:loc_11302
  000112C9  E6310100473F      mov     #1, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  000112CF  4019              add     #1, AR1
  000112D1  C93100473E        mov     AR1, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  000112D6  3C4A              mov     #4, AR2
  000112D8  129CA4            cmpu    AR1 != AR2, TC1
  000112DB  21                || nop
  000112DC  04641C            bcc     loc_112FB, TC1  ; XREF OUT: 0x000112FB:loc_112FB
  000112DF  E6310100473F      mov     #1, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  000112E5  760016A8          mov     #16h, AR2
  000112E9  E6311600479F      mov     #16h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  000112EF  A931004743        mov     *(#word_8E86), AR1  ; XREF OUT: 0x00008E86:word_8E86
  000112F4  6D190205          bcc     loc_114FD, AR1 != #0  ; XREF OUT: 0x000114FD:loc_114FD
  000112F8  060209            b       loc_11504  ; XREF OUT: 0x00011504:loc_11504
loc_112FB:
  ; XREF IN: 0x000112DC(Code_Near_Jump)
  000112FB  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00011300  4A36              b       loc_11338  ; XREF OUT: 0x00011338:loc_11338
loc_11302:
  ; XREF IN: 0x000112C6(Code_Near_Jump)
  00011302  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00011307  4A2F              b       loc_11338  ; XREF OUT: 0x00011338:loc_11338
loc_11309:
  ; XREF IN: 0x000112BB(Code_Near_Jump)
  00011309  E6310000473F      mov     #0, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  0001130F  4019              add     #1, AR1
  00011311  C93100473E        mov     AR1, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00011316  3C8A              mov     #8, AR2
  00011318  1290A4            cmpu    AR1 == AR2, TC1
  0001131B  21                || nop
  0001131C  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00011321  9664              xcc     TC1
  00011323  E6310100473F      mov     #1, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00011329  9664              xcc     TC1
  0001132B  E6310000473E      mov     #0, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00011331  9664              xcc     TC1
  00011333  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
loc_11338:
  ; XREF IN: 0x00010D40(Code_Near_Jump), 0x00010D57(Code_Near_Jump), 0x00010DDA(Code_Near_Jump), 0x00010DE7(Code_Near_Jump), 0x00010E05(Code_Near_Jump), 0x00010F7A(Code_Near_Jump), 0x00010F87(Code_Near_Jump), 0x0001102F(Code_Near_Jump), ... (+6)
  00011338  76001798          mov     #17h, AR1
  0001133C  12A094            cmpu    AR2 == AR1, TC1
  0001133F  21                || nop
  00011340  046476            bcc     loc_113B9, TC1  ; XREF OUT: 0x000113B9:loc_113B9
  00011343  76001898          mov     #18h, AR1
  00011347  12A094            cmpu    AR2 == AR1, TC1
  0001134A  21                || nop
  0001134B  04645F            bcc     loc_113AD, TC1  ; XREF OUT: 0x000113AD:loc_113AD
  0001134E  76001998          mov     #19h, AR1
  00011352  12A094            cmpu    AR2 == AR1, TC1
  00011355  21                || nop
  00011356  046448            bcc     loc_113A1, TC1  ; XREF OUT: 0x000113A1:loc_113A1
  00011359  76001A98          mov     #1Ah, AR1
  0001135D  12AC94            cmpu    AR2 != AR1, TC1
  00011360  21                || nop
  00011361  6D640191          bcc     loc_114F6, TC1  ; XREF OUT: 0x000114F6:loc_114F6
loc_11365:
  ; XREF IN: 0x000111F8(Code_Near_Jump)
  00011365  7A55550A          mov     #5555h << #16, AC0
  00011369  ED3118004734      mov     dbl(*(#dword_8E68)), AC1  ; XREF OUT: 0x00008E68:dword_8E68
  0001136F  7E09AF00          or      #9AFh, AC0, AC0
  00011373  2C10              xor     AC1, AC0
  00011375  08F8E0            call    sub_10C58  ; XREF OUT: 0x00010C58:sub_10C58
  00011378  A9310047B2        mov     *(#word_8F64), AR1  ; XREF OUT: 0x00008F64:word_8F64
  0001137D  129444            cmpu    AR1 < T0, TC1
  00011380  21                || nop
  00011381  6D640171          bcc     loc_114F6, TC1  ; XREF OUT: 0x000114F6:loc_114F6
  00011385  E6311100479F      mov     #11h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  0001138B  E631030047A0      mov     #3, *(#word_8F40)  ; XREF OUT: 0x00008F40:word_8F40
  00011391  A931004743        mov     *(#word_8E86), AR1  ; XREF OUT: 0x00008E86:word_8E86
  00011396  760011A8          mov     #11h, AR2
  0001139A  6D19015F          bcc     loc_114FD, AR1 != #0  ; XREF OUT: 0x000114FD:loc_114FD
  0001139E  060163            b       loc_11504  ; XREF OUT: 0x00011504:loc_11504
loc_113A1:
  ; XREF IN: 0x000110E0(Code_Near_Jump), 0x00011356(Code_Near_Jump)
  000113A1  A931004741        mov     *(#word_8E82), AR1  ; XREF OUT: 0x00008E82:word_8E82
  000113A6  AB31004744        mov     *(#word_8E88), AR3  ; XREF OUT: 0x00008E88:word_8E88
  000113AB  4A16              b       loc_113C3  ; XREF OUT: 0x000113C3:loc_113C3
loc_113AD:
  ; XREF IN: 0x000110C7(Code_Near_Jump), 0x0001134B(Code_Near_Jump)
  000113AD  A931004741        mov     *(#word_8E82), AR1  ; XREF OUT: 0x00008E82:word_8E82
  000113B2  AB31004744        mov     *(#word_8E88), AR3  ; XREF OUT: 0x00008E88:word_8E88
  000113B7  4A0A              b       loc_113C3  ; XREF OUT: 0x000113C3:loc_113C3
loc_113B9:
  ; XREF IN: 0x00010E2C(Code_Near_Jump), 0x00010F72(Code_Near_Jump), 0x000111E3(Code_Near_Jump), 0x00011340(Code_Near_Jump)
  000113B9  A931004741        mov     *(#word_8E82), AR1  ; XREF OUT: 0x00008E82:word_8E82
  000113BE  AB31004744        mov     *(#word_8E88), AR3  ; XREF OUT: 0x00008E88:word_8E88
loc_113C3:
  ; XREF IN: 0x000113AB(Code_Near_Jump), 0x000113B7(Code_Near_Jump)
  000113C3  760015C8          mov     #15h, AR4
  000113C7  12C894            cmpu    AR4 >= AR1, TC1
  000113CA  21                || nop
  000113CB  6D6400D9          bcc     loc_114A8, TC1  ; XREF OUT: 0x000114A8:loc_114A8
  000113CF  76001BC8          mov     #1Bh, AR4
  000113D3  1294C4            cmpu    AR1 < AR4, TC1
  000113D6  21                || nop
  000113D7  046431            bcc     loc_1140B, TC1  ; XREF OUT: 0x0001140B:loc_1140B
  000113DA  129CC4            cmpu    AR1 != AR4, TC1
  000113DD  21                || nop
  000113DE  6D6400C6          bcc     loc_114A8, TC1  ; XREF OUT: 0x000114A8:loc_114A8
  000113E2  A931004742        mov     *(#word_8E84), AR1  ; XREF OUT: 0x00008E84:word_8E84
  000113E7  6D1900BD          bcc     loc_114A8, AR1 != #0  ; XREF OUT: 0x000114A8:loc_114A8
  000113EB  E631040047A0      mov     #4, *(#word_8F40)  ; XREF OUT: 0x00008F40:word_8F40
  000113F1  A9310047B1        mov     *(#word_8F62), AR1  ; XREF OUT: 0x00008F62:word_8F62
  000113F6  1294B4            cmpu    AR1 < AR3, TC1
  000113F9  21                || nop
  000113FA  6D6400B6          bcc     loc_114B4, TC1  ; XREF OUT: 0x000114B4:loc_114B4
  000113FE  E6311100479F      mov     #11h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  00011404  760011A8          mov     #11h, AR2
  00011408  0600B9            b       loc_114C4  ; XREF OUT: 0x000114C4:loc_114C4
loc_1140B:
  ; XREF IN: 0x000113D7(Code_Near_Jump)
  0001140B  A931004735        mov     *(#dword_8E68+2), AR1  ; XREF OUT: 0x00008E6A
  00011410  7FB46899          xor     #0B468h, AR1, AR1
  00011414  7DFFFF09          and     #0FFFFh, AR1, AC0
  00011418  08F83D            call    sub_10C58  ; XREF OUT: 0x00010C58:sub_10C58
  0001141B  A931004742        mov     *(#word_8E84), AR1  ; XREF OUT: 0x00008E84:word_8E84
  00011420  04194D            bcc     loc_11470, AR1 != #0  ; XREF OUT: 0x00011470:loc_11470
  00011423  A9310047AF        mov     *(#word_8F5E), AR1  ; XREF OUT: 0x00008F5E:word_8F5E
  00011428  129444            cmpu    AR1 < T0, TC1
  0001142B  21                || nop
  0001142C  046479            bcc     loc_114A8, TC1  ; XREF OUT: 0x000114A8:loc_114A8
  0001142F  E63101004742      mov     #1, *(#word_8E84)  ; XREF OUT: 0x00008E84:word_8E84
  00011435  E6310000473E      mov     #0, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  0001143B  E6310000473F      mov     #0, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00011441  E63100004744      mov     #0, *(#word_8E88)  ; XREF OUT: 0x00008E88:word_8E88
  00011447  E6310000479C      mov     #0, *(#word_8F38)  ; XREF OUT: 0x00008F38:word_8F38
  0001144D  E6311700479F      mov     #17h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  00011453  6C013392          call    sub_13392  ; XREF OUT: 0x00013392:sub_13392
  00011457  A9310047B1        mov     *(#word_8F62), AR1  ; XREF OUT: 0x00008F62:word_8F62
  0001145C  AA31004744        mov     *(#word_8E88), AR2  ; XREF OUT: 0x00008E88:word_8E88
  00011461  1294A4            cmpu    AR1 < AR2, TC1
  00011464  21                || nop
  00011465  04644C            bcc     loc_114B4, TC1  ; XREF OUT: 0x000114B4:loc_114B4
  00011468  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  0001146D  060054            b       loc_114C4  ; XREF OUT: 0x000114C4:loc_114C4
loc_11470:
  ; XREF IN: 0x00011420(Code_Near_Jump)
  00011470  A9310047B0        mov     *(#word_8F60), AR1  ; XREF OUT: 0x00008F60:word_8F60
  00011475  124894            cmpu    T0 >= AR1, TC1
  00011478  21                || nop
  00011479  04642C            bcc     loc_114A8, TC1  ; XREF OUT: 0x000114A8:loc_114A8
  0001147C  E6310000473E      mov     #0, *(#word_8E7C)  ; XREF OUT: 0x00008E7C:word_8E7C
  00011482  E6310000473F      mov     #0, *(#word_8E7E)  ; XREF OUT: 0x00008E7E:word_8E7E
  00011488  E63100004744      mov     #0, *(#word_8E88)  ; XREF OUT: 0x00008E88:word_8E88
  0001148E  E6310000479C      mov     #0, *(#word_8F38)  ; XREF OUT: 0x00008F38:word_8F38
  00011494  E6311700479F      mov     #17h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  0001149A  6C013392          call    sub_13392  ; XREF OUT: 0x00013392:sub_13392
  0001149E  AB31004744        mov     *(#word_8E88), AR3  ; XREF OUT: 0x00008E88:word_8E88
  000114A3  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
loc_114A8:
  ; XREF IN: 0x000113CB(Code_Near_Jump), 0x000113DE(Code_Near_Jump), 0x000113E7(Code_Near_Jump), 0x0001142C(Code_Near_Jump), 0x00011479(Code_Near_Jump)
  000114A8  A9310047B1        mov     *(#word_8F62), AR1  ; XREF OUT: 0x00008F62:word_8F62
  000114AD  1298B4            cmpu    AR1 >= AR3, TC1
  000114B0  21                || nop
  000114B1  046410            bcc     loc_114C4, TC1  ; XREF OUT: 0x000114C4:loc_114C4
loc_114B4:
  ; XREF IN: 0x000113FA(Code_Near_Jump), 0x00011465(Code_Near_Jump)
  000114B4  E6311100479F      mov     #11h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  000114BA  E631030047A0      mov     #3, *(#word_8F40)  ; XREF OUT: 0x00008F40:word_8F40
  000114C0  760011A8          mov     #11h, AR2
loc_114C4:
  ; XREF IN: 0x00011408(Code_Near_Jump), 0x0001146D(Code_Near_Jump), 0x000114B1(Code_Near_Jump)
  000114C4  7A55550A          mov     #5555h << #16, AC0
  000114C8  ED3118004734      mov     dbl(*(#dword_8E68)), AC1  ; XREF OUT: 0x00008E68:dword_8E68
  000114CE  7E09AF00          or      #9AFh, AC0, AC0
  000114D2  2C10              xor     AC1, AC0
  000114D4  08F781            call    sub_10C58  ; XREF OUT: 0x00010C58:sub_10C58
  000114D7  A9310047B2        mov     *(#word_8F64), AR1  ; XREF OUT: 0x00008F64:word_8F64
  000114DC  129444            cmpu    AR1 < T0, TC1
  000114DF  21                || nop
  000114E0  9674              xcc     !TC1
  000114E2  E6311100479F      mov     #11h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  000114E8  9674              xcc     !TC1
  000114EA  E631030047A0      mov     #3, *(#word_8F40)  ; XREF OUT: 0x00008F40:word_8F40
  000114F0  760011A8          mov     #11h, AR2
  000114F4  9EF4              xccpart !TC1
loc_114F6:
  ; XREF IN: 0x00011361(Code_Near_Jump), 0x00011381(Code_Near_Jump)
  000114F6  A931004743        mov     *(#word_8E86), AR1  ; XREF OUT: 0x00008E86:word_8E86
  000114FB  6389              bcc     loc_11504, AR1 == #0  ; XREF OUT: 0x00011504:loc_11504
loc_114FD:
  ; XREF IN: 0x000112F4(Code_Near_Jump), 0x0001139A(Code_Near_Jump)
  000114FD  4219              sub     #1, AR1
  000114FF  C931004743        mov     AR1, *(#word_8E86)  ; XREF OUT: 0x00008E86:word_8E86
loc_11504:
  ; XREF IN: 0x000112F8(Code_Near_Jump), 0x0001139E(Code_Near_Jump), 0x000114FB(Code_Near_Jump)
  00011504  760011B8          mov     #11h, AR3
  00011508  12ACB4            cmpu    AR2 != AR3, TC1
  0001150B  21                || nop
  0001150C  66E4              bcc     loc_1151B, TC1  ; XREF OUT: 0x0001151B:loc_1151B
  0001150E  08F759            call    sub_10C6A  ; XREF OUT: 0x00010C6A:sub_10C6A
  00011511  AA3100479F        mov     *(#word_8F3E), AR2  ; XREF OUT: 0x00008F3E:word_8F3E
  00011516  A931004743        mov     *(#word_8E86), AR1  ; XREF OUT: 0x00008E86:word_8E86
loc_1151B:
  ; XREF IN: 0x0001150C(Code_Near_Jump)
  0001151B  040A55            bcc     loc_11573, AR2 == #0  ; XREF OUT: 0x00011573:loc_11573
  0001151E  12A0B4            cmpu    AR2 == AR3, TC1
  00011521  21                || nop
  00011522  04644E            bcc     loc_11573, TC1  ; XREF OUT: 0x00011573:loc_11573
  00011525  760012B8          mov     #12h, AR3
  00011529  12A0B4            cmpu    AR2 == AR3, TC1
  0001152C  21                || nop
  0001152D  046443            bcc     loc_11573, TC1  ; XREF OUT: 0x00011573:loc_11573
  00011530  760013B8          mov     #13h, AR3
  00011534  12A0B4            cmpu    AR2 == AR3, TC1
  00011537  21                || nop
  00011538  046438            bcc     loc_11573, TC1  ; XREF OUT: 0x00011573:loc_11573
  0001153B  760014B8          mov     #14h, AR3
  0001153F  12A0B4            cmpu    AR2 == AR3, TC1
  00011542  21                || nop
  00011543  04641C            bcc     loc_11562, TC1  ; XREF OUT: 0x00011562:loc_11562
  00011546  760015B8          mov     #15h, AR3
  0001154A  12A0B4            cmpu    AR2 == AR3, TC1
  0001154D  21                || nop
  0001154E  046411            bcc     loc_11562, TC1  ; XREF OUT: 0x00011562:loc_11562
  00011551  760016B8          mov     #16h, AR3
  00011555  12A0B4            cmpu    AR2 == AR3, TC1
  00011558  21                || nop
  00011559  63E4              bcc     loc_11562, TC1  ; XREF OUT: 0x00011562:loc_11562
  0001155B  041917            bcc     loc_11575, AR1 != #0  ; XREF OUT: 0x00011575:loc_11575
  0001155E  4A23              b       loc_11585  ; XREF OUT: 0x00011585:loc_11585
  00011560  3D09              || mov #0, AR1
loc_11562:
  ; XREF IN: 0x00011543(Code_Near_Jump), 0x0001154E(Code_Near_Jump), 0x00011559(Code_Near_Jump)
  00011562  041910            bcc     loc_11575, AR1 != #0  ; XREF OUT: 0x00011575:loc_11575
  00011565  E631020047A7      mov     #2, *(#word_8F4E)  ; XREF OUT: 0x00008F4E:word_8F4E
  0001156B  EC31BE00479F      amar    *(#word_8F3E), XAR3  ; XREF OUT: 0x00008F3E:word_8F3E
  00011571  4A1D              b       loc_11590  ; XREF OUT: 0x00011590:loc_11590
loc_11573:
  ; XREF IN: 0x0001151B(Code_Near_Jump), 0x00011522(Code_Near_Jump), 0x0001152D(Code_Near_Jump), 0x00011538(Code_Near_Jump)
  00011573  6709              bcc     loc_11583, AR1 == #0  ; XREF OUT: 0x00011583:loc_11583
loc_11575:
  ; XREF IN: 0x0001155B(Code_Near_Jump), 0x00011562(Code_Near_Jump)
  00011575  E631030047A7      mov     #3, *(#word_8F4E)  ; XREF OUT: 0x00008F4E:word_8F4E
  0001157B  EC31BE00479F      amar    *(#word_8F3E), XAR3  ; XREF OUT: 0x00008F3E:word_8F3E
  00011581  4A0D              b       loc_11590  ; XREF OUT: 0x00011590:loc_11590
loc_11583:
  ; XREF IN: 0x00011573(Code_Near_Jump)
  00011583  3C19              mov     #1, AR1
loc_11585:
  ; XREF IN: 0x0001155E(Code_Near_Jump)
  00011585  C9310047A7        mov     AR1, *(#word_8F4E)  ; XREF OUT: 0x00008F4E:word_8F4E
  0001158A  EC31BE00479F      amar    *(#word_8F3E), XAR3  ; XREF OUT: 0x00008F3E:word_8F3E
loc_11590:
  ; XREF IN: 0x00011571(Code_Near_Jump), 0x00011581(Code_Near_Jump)
  00011590  90D0              mov     XAR5, AC0
  00011592  6280              bcc     loc_11599, AC0 == #0  ; XREF OUT: 0x00011599:loc_11599
  00011594  4C08              rpt     #8
  00011596  806694            mov     *AR3+, *AR5+
loc_11599:
  ; XREF IN: 0x00011592(Code_Near_Jump)
  00011599  4E01              aadd    #1, SP
  0001159B  50D4              popboth XAR5
  0001159D  5062              pop     T2
  0001159F  4804              ret
