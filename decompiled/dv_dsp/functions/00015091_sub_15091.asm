; ============================================================================
; Function: sub_15091
; Address:  0x00015091 - 0x000156AE (size=1565 bytes, chunks=1)
; Callers (1):
;   <- 0x00014BAA (sub_14B17) [Code_Near_Call]
; Callees (5):
;   -> 0x0000A6DF (sub_A6DF) [Code_Near_Call]
;   -> 0x00014F5A (sub_14F5A) [Code_Near_Call]
;   -> 0x00015006 (sub_15006) [Code_Near_Call]
;   -> 0x000199E0 (sub_199E0) [Code_Near_Call]
;   -> 0x000167A6 (sub_167A6) [Code_Near_Call]
; ============================================================================

sub_15091:
  ; XREF IN: 0x00014BAA(Code_Near_Call)
  00015091  5066              psh     T2
  00015093  50D5              pshboth XAR5
  00015095  4EFB              aadd    #-5, SP
  00015097  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00015099  A931004978        mov     *(#word_92F0), AR1  ; XREF OUT: 0x000092F0:word_92F0
  0001509E  6319              bcc     loc_150A6, AR1 != #0  ; XREF OUT: 0x000150A6:loc_150A6
  000150A0  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  000150A2  3499              neg     AR1
  000150A4  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
loc_150A6:
  ; XREF IN: 0x0001509E(Code_Near_Jump)
  000150A6  904A              mov     XSP, XAR2
  000150A8  9048              mov     XSP, XAR0
  000150AA  EC31BE0047B3      amar    *(#word_8F66), XAR3  ; XREF OUT: 0x00008F66:word_8F66
  000150B0  EC319E005169      amar    *(#word_A2D2), XAR1  ; XREF OUT: 0x0000A2D2:word_A2D2
  000150B6  76002B58          mov     #2Bh, T1
  000150BA  B443              amar    *AR2+
  000150BC  3D14              || mov #1, T0
  000150BE  6C00A6DF          call    sub_A6DF  ; XREF OUT: 0x0000A6DF:sub_A6DF
  000150C2  A9310047EA        mov     *(#word_8FD4), AR1  ; XREF OUT: 0x00008FD4:word_8FD4
  000150C7  C9310047EB        mov     AR1, *(#word_8FD6)  ; XREF OUT: 0x00008FD6:word_8FD6
  000150CC  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  000150CE  C9310047EA        mov     AR1, *(#word_8FD4)  ; XREF OUT: 0x00008FD4:word_8FD4
  000150D3  7600BEA8          mov     #0BEh, AR2
  000150D7  A93100496A        mov     *(#word_92D4), AR1  ; XREF OUT: 0x000092D4:word_92D4
  000150DC  1294A4            cmpu    AR1 < AR2, TC1
  000150DF  21                || nop
  000150E0  3C09              mov     #0, AR1
  000150E2  9EF4              xccpart !TC1
  000150E4  EC31BE0047E0      amar    *(#word_8FC0), XAR3  ; XREF OUT: 0x00008FC0:word_8FC0
  000150EA  7DFFFF09          and     #0FFFFh, AR1, AC0
  000150EE  90B1              mov     XAR3, AC1
  000150F0  2410              add     AC1, AC0
  000150F2  900A              mov     AC0, XAR2
  000150F4  AC02              mov     IFR0, AR4  ; XREF OUT: 0x00000002:MMR_IFR0
  000150F6  CC4D000E          mov     AR4, *AR2(#0Eh)
  000150FA  CC4D00CC          mov     AR4, *AR2(#0CCh)
  000150FE  EC61DE            amar    *AR3, XAR5
  00015101  7DFFFF19          and     #0FFFFh, AR1, AC1
  00015105  90D0              mov     XAR5, AC0
  00015107  2410              add     AC1, AC0
  00015109  900B              mov     AC0, XAR3
  0001510B  AA6D00C2          mov     *AR3(#0C2h), AR2
  0001510F  CA310047EC        mov     AR2, *(#word_8FD8)  ; XREF OUT: 0x00008FD8:word_8FD8
  00015114  7600BEB8          mov     #0BEh, AR3
  00015118  7B000AA9          add     #0Ah, AR1, AR2
  0001511C  12A4B4            cmpu    AR2 < AR3, TC1
  0001511F  21                || nop
  00015120  6764              bcc     loc_15130, TC1  ; XREF OUT: 0x00015130:loc_15130
  00015122  7DFFFF0A          and     #0FFFFh, AR2, AC0
  00015126  900B              mov     AC0, XAR3
  00015128  B46FFF42          amar    *+AR3(#-0BEh)
  0001512C  90B0              mov     XAR3, AC0
  0001512E  220A              mov     AC0, AR2
loc_15130:
  ; XREF IN: 0x00015120(Code_Near_Jump)
  00015130  CA3100496B        mov     AR2, *(#word_92D6)  ; XREF OUT: 0x000092D6:word_92D6
  00015135  4019              add     #1, AR1
  00015137  7600BEA8          mov     #0BEh, AR2
  0001513B  1294A4            cmpu    AR1 < AR2, TC1
  0001513E  21                || nop
  0001513F  3C09              mov     #0, AR1
  00015141  9EF4              xccpart !TC1
  00015143  C93100496A        mov     AR1, *(#word_92D4)  ; XREF OUT: 0x000092D4:word_92D4
  00015148  3C06              mov     #0, T2
  0001514A  AA310047E5        mov     *(#word_8FCA), AR2  ; XREF OUT: 0x00008FCA:word_8FCA
  0001514F  3C19              mov     #1, AR1
  00015151  12A094            cmpu    AR2 == AR1, TC1
  00015154  21                || nop
  00015155  6D6401C4          bcc     loc_1531D, TC1  ; XREF OUT: 0x0001531D:loc_1531D
  00015159  3C2B              mov     #2, AR3
  0001515B  A931004971        mov     *(#word_92E2), AR1  ; XREF OUT: 0x000092E2:word_92E2
  00015160  1290B4            cmpu    AR1 == AR3, TC1
  00015163  21                || nop
  00015164  6D6401B5          bcc     loc_1531D, TC1  ; XREF OUT: 0x0001531D:loc_1531D
  00015168  6D1A0443          bcc     loc_155AF, AR2 != #0  ; XREF OUT: 0x000155AF:loc_155AF
  0001516C  6D19043F          bcc     loc_155AF, AR1 != #0  ; XREF OUT: 0x000155AF:loc_155AF
  00015170  A93100496C        mov     *(#word_92D8), AR1  ; XREF OUT: 0x000092D8:word_92D8
  00015175  C93100496D        mov     AR1, *(#word_92DA)  ; XREF OUT: 0x000092DA:word_92DA
  0001517A  A93100496E        mov     *(#word_92DC), AR1  ; XREF OUT: 0x000092DC:word_92DC
  0001517F  C93100496F        mov     AR1, *(#word_92DE)  ; XREF OUT: 0x000092DE:word_92DE
  00015184  9048              mov     XSP, XAR0
  00015186  B40F0002          amar    *+AR0(#2)
  0001518A  08FDCD            call    sub_14F5A  ; XREF OUT: 0x00014F5A:sub_14F5A
  0001518D  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0001518F  C93100496C        mov     AR1, *(#word_92D8)  ; XREF OUT: 0x000092D8:word_92D8
  00015194  A931004976        mov     *(#word_92EC), AR1  ; XREF OUT: 0x000092EC:word_92EC
  00015199  AA3100496C        mov     *(#word_92D8), AR2  ; XREF OUT: 0x000092D8:word_92D8
  0001519E  1294A4            cmpu    AR1 < AR2, TC1
  000151A1  21                || nop
  000151A2  9674              xcc     !TC1
  000151A4  F5310010004970    or      #10h, *(#word_92E0)  ; XREF OUT: 0x000092E0:word_92E0
  000151AB  A931004970        mov     *(#word_92E0), AR1  ; XREF OUT: 0x000092E0:word_92E0
  000151B0  EC0898            btst    @4, AR1, TC1
  000151B3  6D740092          bcc     loc_15249, !TC1  ; XREF OUT: 0x00015249:loc_15249
  000151B7  AA3100496D        mov     *(#word_92DA), AR2  ; XREF OUT: 0x000092DA:word_92DA
  000151BC  AB3100496C        mov     *(#word_92D8), AR3  ; XREF OUT: 0x000092D8:word_92D8
  000151C1  12A8B4            cmpu    AR2 >= AR3, TC1
  000151C4  21                || nop
  000151C5  6D640080          bcc     loc_15249, TC1  ; XREF OUT: 0x00015249:loc_15249
  000151C9  AA3100496B        mov     *(#word_92D6), AR2  ; XREF OUT: 0x000092D6:word_92D6
  000151CE  421A              sub     #1, AR2
  000151D0  90D0              mov     XAR5, AC0
  000151D2  7DFFFF1A          and     #0FFFFh, AR2, AC1
  000151D6  2410              add     AC1, AC0
  000151D8  900B              mov     AC0, XAR3
  000151DA  AA6D0090          mov     *AR3(#90h), AR2
  000151DE  D66DAA009A        add     *AR3(#9Ah), AR2
  000151E3  D66DAA002C        add     *AR3(#2Ch), AR2
  000151E8  D66DAA0022        add     *AR3(#22h), AR2
  000151ED  22A0              mov     AR2, AC0
  000151EF  10053D            sfts    AC0, #-3
  000151F2  76F000B0          bfxtr   #0F000h, AC0, AR3
  000151F6  24AB              add     AR2, AR3
  000151F8  22B0              mov     AR3, AC0
  000151FA  10053C            sfts    AC0, #-4
  000151FD  1A2099            or      #20h, AR1, AR1
  00015200  C931004970        mov     AR1, *(#word_92E0)  ; XREF OUT: 0x000092E0:word_92E0
  00015205  E631010047E4      mov     #1, *(#word_8FC8)  ; XREF OUT: 0x00008FC8:word_8FC8
  0001520B  E631030047E7      mov     #3, *(#word_8FCE)  ; XREF OUT: 0x00008FCE:word_8FCE
  00015211  E631000047E8      mov     #0, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  00015217  FB31270F0047E0    mov     #270Fh, *(#word_8FC0)  ; XREF OUT: 0x00008FC0:word_8FC0
  0001521E  E631000047E1      mov     #0, *(#word_8FC2)  ; XREF OUT: 0x00008FC2:word_8FC2
  00015224  FB31270F0047E2    mov     #270Fh, *(#word_8FC4)  ; XREF OUT: 0x00008FC4:word_8FC4
  0001522B  E631000047E3      mov     #0, *(#word_8FC6)  ; XREF OUT: 0x00008FC6:word_8FC6
  00015231  C0310047E6        mov     AC0, *(#word_8FCC)  ; XREF OUT: 0x00008FCC:word_8FCC
  00015236  E6310A0047E9      mov     #0Ah, *(#word_8FD2)  ; XREF OUT: 0x00008FD2:word_8FD2
  0001523C  FB31040000496C    mov     #400h, *(#word_92D8)  ; XREF OUT: 0x000092D8:word_92D8
  00015243  E631010047E5      mov     #1, *(#word_8FCA)  ; XREF OUT: 0x00008FCA:word_8FCA
loc_15249:
  ; XREF IN: 0x000151B3(Code_Near_Jump), 0x000151C5(Code_Near_Jump)
  00015249  A906              mov     ST1_55, AR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  0001524B  C93100496E        mov     AR1, *(#word_92DC)  ; XREF OUT: 0x000092DC:word_92DC
  00015250  AA3100496E        mov     *(#word_92DC), AR2  ; XREF OUT: 0x000092DC:word_92DC
  00015255  A931004977        mov     *(#word_92EE), AR1  ; XREF OUT: 0x000092EE:word_92EE
  0001525A  1294A4            cmpu    AR1 < AR2, TC1
  0001525D  21                || nop
  0001525E  9674              xcc     !TC1
  00015260  F5310040004970    or      #40h, *(#word_92E0)  ; XREF OUT: 0x000092E0:word_92E0
  00015267  DC3160004970      btst    #6, *(#word_92E0), TC1  ; XREF OUT: 0x000092E0:word_92E0
  0001526D  6D74033E          bcc     loc_155AF, !TC1  ; XREF OUT: 0x000155AF:loc_155AF
  00015271  A93100496F        mov     *(#word_92DE), AR1  ; XREF OUT: 0x000092DE:word_92DE
  00015276  AA3100496E        mov     *(#word_92DC), AR2  ; XREF OUT: 0x000092DC:word_92DC
  0001527B  1298A4            cmpu    AR1 >= AR2, TC1
  0001527E  21                || nop
  0001527F  6D64032C          bcc     loc_155AF, TC1  ; XREF OUT: 0x000155AF:loc_155AF
  00015283  A931004A2A        mov     *(#word_9454), AR1  ; XREF OUT: 0x00009454:word_9454
  00015288  9609              xcc     AR1 == #0
  0001528A  E63100004970      mov     #0, *(#word_92E0)  ; XREF OUT: 0x000092E0:word_92E0
  00015290  6D09031B          bcc     loc_155AF, AR1 == #0  ; XREF OUT: 0x000155AF:loc_155AF
  00015294  A93100496B        mov     *(#word_92D6), AR1  ; XREF OUT: 0x000092D6:word_92D6
  00015299  4219              sub     #1, AR1
  0001529B  90D0              mov     XAR5, AC0
  0001529D  7DFFFF19          and     #0FFFFh, AR1, AC1
  000152A1  2410              add     AC1, AC0
  000152A3  900B              mov     AC0, XAR3
  000152A5  A96D009A          mov     *AR3(#9Ah), AR1
  000152A9  D66D9900A4        add     *AR3(#0A4h), AR1
  000152AE  D66D99005E        add     *AR3(#5Eh), AR1
  000152B3  D66D990054        add     *AR3(#54h), AR1
  000152B8  2290              mov     AR1, AC0
  000152BA  10053D            sfts    AC0, #-3
  000152BD  76F000A0          bfxtr   #0F000h, AC0, AR2
  000152C1  249A              add     AR1, AR2
  000152C3  22A0              mov     AR2, AC0
  000152C5  10053C            sfts    AC0, #-4
  000152C8  F5310080004970    or      #80h, *(#word_92E0)  ; XREF OUT: 0x000092E0:word_92E0
  000152CF  E631010047E4      mov     #1, *(#word_8FC8)  ; XREF OUT: 0x00008FC8:word_8FC8
  000152D5  E631030047E7      mov     #3, *(#word_8FCE)  ; XREF OUT: 0x00008FCE:word_8FCE
  000152DB  E631000047E8      mov     #0, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  000152E1  FB31270F0047E0    mov     #270Fh, *(#word_8FC0)  ; XREF OUT: 0x00008FC0:word_8FC0
  000152E8  E631000047E1      mov     #0, *(#word_8FC2)  ; XREF OUT: 0x00008FC2:word_8FC2
  000152EE  FB31270F0047E2    mov     #270Fh, *(#word_8FC4)  ; XREF OUT: 0x00008FC4:word_8FC4
  000152F5  E631000047E3      mov     #0, *(#word_8FC6)  ; XREF OUT: 0x00008FC6:word_8FC6
  000152FB  C0310047E6        mov     AC0, *(#word_8FCC)  ; XREF OUT: 0x00008FCC:word_8FCC
  00015300  E6310A0047E9      mov     #0Ah, *(#word_8FD2)  ; XREF OUT: 0x00008FD2:word_8FD2
  00015306  FB31040000496C    mov     #400h, *(#word_92D8)  ; XREF OUT: 0x000092D8:word_92D8
  0001530D  FB31040000496E    mov     #400h, *(#word_92DC)  ; XREF OUT: 0x000092DC:word_92DC
  00015314  E631010047E5      mov     #1, *(#word_8FCA)  ; XREF OUT: 0x00008FCA:word_8FCA
  0001531A  060292            b       loc_155AF  ; XREF OUT: 0x000155AF:loc_155AF
loc_1531D:
  ; XREF IN: 0x00015155(Code_Near_Jump), 0x00015164(Code_Near_Jump)
  0001531D  A9310047EB        mov     *(#word_8FD6), AR1  ; XREF OUT: 0x00008FD6:word_8FD6
  00015322  AA310047EA        mov     *(#word_8FD4), AR2  ; XREF OUT: 0x00008FD4:word_8FD4
  00015327  1298A0            cmp     AR1 >= AR2, TC1
  0001532A  21                || nop
  0001532B  6D64009B          bcc     loc_153CA, TC1  ; XREF OUT: 0x000153CA:loc_153CA
  0001532F  A9310047E1        mov     *(#word_8FC2), AR1  ; XREF OUT: 0x00008FC2:word_8FC2
  00015334  6D09008A          bcc     loc_153C2, AR1 == #0  ; XREF OUT: 0x000153C2:loc_153C2
  00015338  3CBA              mov     #0Bh, AR2
  0001533A  A9310047E0        mov     *(#word_8FC0), AR1  ; XREF OUT: 0x00008FC0:word_8FC0
  0001533F  1290A4            cmpu    AR1 == AR2, TC1
  00015342  21                || nop
  00015343  64E4              bcc     loc_1534E, TC1  ; XREF OUT: 0x0001534E:loc_1534E
  00015345  3CCA              mov     #0Ch, AR2
  00015347  129CA4            cmpu    AR1 != AR2, TC1
  0001534A  21                || nop
  0001534B  046465            bcc     loc_153B3, TC1  ; XREF OUT: 0x000153B3:loc_153B3
loc_1534E:
  ; XREF IN: 0x00015343(Code_Near_Jump)
  0001534E  3C2A              mov     #2, AR2
  00015350  A9310047E4        mov     *(#word_8FC8), AR1  ; XREF OUT: 0x00008FC8:word_8FC8
  00015355  12A490            cmp     AR2 < AR1, TC1
  00015358  21                || nop
  00015359  046416            bcc     loc_15372, TC1  ; XREF OUT: 0x00015372:loc_15372
  0001535C  1290A0            cmp     AR1 == AR2, TC1
  0001535F  21                || nop
  00015360  046438            bcc     loc_1539B, TC1  ; XREF OUT: 0x0001539B:loc_1539B
  00015363  040946            bcc     loc_153AC, AR1 == #0  ; XREF OUT: 0x000153AC:loc_153AC
  00015366  3C1A              mov     #1, AR2
  00015368  1290A4            cmpu    AR1 == AR2, TC1
  0001536B  21                || nop
  0001536C  046435            bcc     loc_153A4, TC1  ; XREF OUT: 0x000153A4:loc_153A4
  0001536F  060041            b       loc_153B3  ; XREF OUT: 0x000153B3:loc_153B3
loc_15372:
  ; XREF IN: 0x00015359(Code_Near_Jump)
  00015372  3C3B              mov     #3, AR3
  00015374  7C0003A9          sub     #3, AR1, AR2
  00015378  12B8A4            cmpu    AR3 >= AR2, TC1
  0001537B  21                || nop
  0001537C  046413            bcc     loc_15392, TC1  ; XREF OUT: 0x00015392:loc_15392
  0001537F  3C2A              mov     #2, AR2
  00015381  4279              sub     #7, AR1
  00015383  12A894            cmpu    AR2 >= AR1, TC1
  00015386  21                || nop
  00015387  9664              xcc     TC1
  00015389  F73100020047E8    add     #2, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  00015390  4A21              b       loc_153B3  ; XREF OUT: 0x000153B3:loc_153B3
loc_15392:
  ; XREF IN: 0x0001537C(Code_Near_Jump)
  00015392  F731FFFE0047E8    add     #-2, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  00015399  4A18              b       loc_153B3  ; XREF OUT: 0x000153B3:loc_153B3
loc_1539B:
  ; XREF IN: 0x00015360(Code_Near_Jump)
  0001539B  F731FFFF0047E8    add     #-1, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  000153A2  4A0F              b       loc_153B3  ; XREF OUT: 0x000153B3:loc_153B3
loc_153A4:
  ; XREF IN: 0x0001536C(Code_Near_Jump)
  000153A4  E631000047E8      mov     #0, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  000153AA  4A07              b       loc_153B3  ; XREF OUT: 0x000153B3:loc_153B3
loc_153AC:
  ; XREF IN: 0x00015363(Code_Near_Jump)
  000153AC  F73100010047E8    add     #1, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
loc_153B3:
  ; XREF IN: 0x0001534B(Code_Near_Jump), 0x0001536F(Code_Near_Jump), 0x00015390(Code_Near_Jump), 0x00015399(Code_Near_Jump), 0x000153A2(Code_Near_Jump), 0x000153AA(Code_Near_Jump)
  000153B3  E631000047E1      mov     #0, *(#word_8FC2)  ; XREF OUT: 0x00008FC2:word_8FC2
  000153B9  FB31270F0047E0    mov     #270Fh, *(#word_8FC0)  ; XREF OUT: 0x00008FC0:word_8FC0
  000153C0  4A0E              b       loc_153D0  ; XREF OUT: 0x000153D0:loc_153D0
loc_153C2:
  ; XREF IN: 0x00015334(Code_Near_Jump)
  000153C2  E631000047E0      mov     #0, *(#word_8FC0)  ; XREF OUT: 0x00008FC0:word_8FC0
  000153C8  4A06              b       loc_153D0  ; XREF OUT: 0x000153D0:loc_153D0
loc_153CA:
  ; XREF IN: 0x0001532B(Code_Near_Jump)
  000153CA  E631010047E1      mov     #1, *(#word_8FC2)  ; XREF OUT: 0x00008FC2:word_8FC2
loc_153D0:
  ; XREF IN: 0x000153C0(Code_Near_Jump), 0x000153C8(Code_Near_Jump)
  000153D0  76270FA8          mov     #270Fh, AR2
  000153D4  A9310047E0        mov     *(#word_8FC0), AR1  ; XREF OUT: 0x00008FC0:word_8FC0
  000153D9  1290A4            cmpu    AR1 == AR2, TC1
  000153DC  21                || nop
  000153DD  04643A            bcc     loc_1541A, TC1  ; XREF OUT: 0x0001541A:loc_1541A
  000153E0  4019              add     #1, AR1
  000153E2  C9310047E0        mov     AR1, *(#word_8FC0)  ; XREF OUT: 0x00008FC0:word_8FC0
  000153E7  F03100060047E0    cmp     *(#word_8FC0) == #6, TC1  ; XREF OUT: 0x00008FC0:word_8FC0
  000153EE  047429            bcc     loc_1541A, !TC1  ; XREF OUT: 0x0001541A:loc_1541A
  000153F1  A031004974        mov     *(#word_92E8), AC0  ; XREF OUT: 0x000092E8:word_92E8
  000153F6  AA310047EA        mov     *(#word_8FD4), AR2  ; XREF OUT: 0x00008FD4:word_8FD4
  000153FB  76800090          bfxtr   #8000h, AC0, AR1
  000153FF  32AA              abs     AR2
  00015401  2409              add     AC0, AR1
  00015403  4449              sfts    AR1, #-1
  00015405  1298A0            cmp     AR1 >= AR2, TC1
  00015408  21                || nop
  00015409  9674              xcc     !TC1
  0001540B  E631000047E1      mov     #0, *(#word_8FC2)  ; XREF OUT: 0x00008FC2:word_8FC2
  00015411  9674              xcc     !TC1
  00015413  FB31270F0047E0    mov     #270Fh, *(#word_8FC0)  ; XREF OUT: 0x00008FC0:word_8FC0
loc_1541A:
  ; XREF IN: 0x000153DD(Code_Near_Jump), 0x000153EE(Code_Near_Jump)
  0001541A  A9310047EB        mov     *(#word_8FD6), AR1  ; XREF OUT: 0x00008FD6:word_8FD6
  0001541F  AA310047EA        mov     *(#word_8FD4), AR2  ; XREF OUT: 0x00008FD4:word_8FD4
  00015424  12A890            cmp     AR2 >= AR1, TC1
  00015427  21                || nop
  00015428  6D64009B          bcc     loc_154C7, TC1  ; XREF OUT: 0x000154C7:loc_154C7
  0001542C  A9310047E3        mov     *(#word_8FC6), AR1  ; XREF OUT: 0x00008FC6:word_8FC6
  00015431  6D09008A          bcc     loc_154BF, AR1 == #0  ; XREF OUT: 0x000154BF:loc_154BF
  00015435  3CBA              mov     #0Bh, AR2
  00015437  A9310047E2        mov     *(#word_8FC4), AR1  ; XREF OUT: 0x00008FC4:word_8FC4
  0001543C  1290A4            cmpu    AR1 == AR2, TC1
  0001543F  21                || nop
  00015440  64E4              bcc     loc_1544B, TC1  ; XREF OUT: 0x0001544B:loc_1544B
  00015442  3CCA              mov     #0Ch, AR2
  00015444  129CA4            cmpu    AR1 != AR2, TC1
  00015447  21                || nop
  00015448  046465            bcc     loc_154B0, TC1  ; XREF OUT: 0x000154B0:loc_154B0
loc_1544B:
  ; XREF IN: 0x00015440(Code_Near_Jump)
  0001544B  3C2A              mov     #2, AR2
  0001544D  A9310047E4        mov     *(#word_8FC8), AR1  ; XREF OUT: 0x00008FC8:word_8FC8
  00015452  12A490            cmp     AR2 < AR1, TC1
  00015455  21                || nop
  00015456  046416            bcc     loc_1546F, TC1  ; XREF OUT: 0x0001546F:loc_1546F
  00015459  1290A0            cmp     AR1 == AR2, TC1
  0001545C  21                || nop
  0001545D  046438            bcc     loc_15498, TC1  ; XREF OUT: 0x00015498:loc_15498
  00015460  040946            bcc     loc_154A9, AR1 == #0  ; XREF OUT: 0x000154A9:loc_154A9
  00015463  3C1A              mov     #1, AR2
  00015465  1290A4            cmpu    AR1 == AR2, TC1
  00015468  21                || nop
  00015469  046435            bcc     loc_154A1, TC1  ; XREF OUT: 0x000154A1:loc_154A1
  0001546C  060041            b       loc_154B0  ; XREF OUT: 0x000154B0:loc_154B0
loc_1546F:
  ; XREF IN: 0x00015456(Code_Near_Jump)
  0001546F  3C3B              mov     #3, AR3
  00015471  7C0003A9          sub     #3, AR1, AR2
  00015475  12B8A4            cmpu    AR3 >= AR2, TC1
  00015478  21                || nop
  00015479  046413            bcc     loc_1548F, TC1  ; XREF OUT: 0x0001548F:loc_1548F
  0001547C  3C2A              mov     #2, AR2
  0001547E  4279              sub     #7, AR1
  00015480  12A894            cmpu    AR2 >= AR1, TC1
  00015483  21                || nop
  00015484  9664              xcc     TC1
  00015486  F73100020047E8    add     #2, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  0001548D  4A21              b       loc_154B0  ; XREF OUT: 0x000154B0:loc_154B0
loc_1548F:
  ; XREF IN: 0x00015479(Code_Near_Jump)
  0001548F  F731FFFE0047E8    add     #-2, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  00015496  4A18              b       loc_154B0  ; XREF OUT: 0x000154B0:loc_154B0
loc_15498:
  ; XREF IN: 0x0001545D(Code_Near_Jump)
  00015498  F731FFFF0047E8    add     #-1, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  0001549F  4A0F              b       loc_154B0  ; XREF OUT: 0x000154B0:loc_154B0
loc_154A1:
  ; XREF IN: 0x00015469(Code_Near_Jump)
  000154A1  E631000047E8      mov     #0, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  000154A7  4A07              b       loc_154B0  ; XREF OUT: 0x000154B0:loc_154B0
loc_154A9:
  ; XREF IN: 0x00015460(Code_Near_Jump)
  000154A9  F73100010047E8    add     #1, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
loc_154B0:
  ; XREF IN: 0x00015448(Code_Near_Jump), 0x0001546C(Code_Near_Jump), 0x0001548D(Code_Near_Jump), 0x00015496(Code_Near_Jump), 0x0001549F(Code_Near_Jump), 0x000154A7(Code_Near_Jump)
  000154B0  E631000047E3      mov     #0, *(#word_8FC6)  ; XREF OUT: 0x00008FC6:word_8FC6
  000154B6  FB31270F0047E2    mov     #270Fh, *(#word_8FC4)  ; XREF OUT: 0x00008FC4:word_8FC4
  000154BD  4A0E              b       loc_154CD  ; XREF OUT: 0x000154CD:loc_154CD
loc_154BF:
  ; XREF IN: 0x00015431(Code_Near_Jump)
  000154BF  E631000047E2      mov     #0, *(#word_8FC4)  ; XREF OUT: 0x00008FC4:word_8FC4
  000154C5  4A06              b       loc_154CD  ; XREF OUT: 0x000154CD:loc_154CD
loc_154C7:
  ; XREF IN: 0x00015428(Code_Near_Jump)
  000154C7  E631010047E3      mov     #1, *(#word_8FC6)  ; XREF OUT: 0x00008FC6:word_8FC6
loc_154CD:
  ; XREF IN: 0x000154BD(Code_Near_Jump), 0x000154C5(Code_Near_Jump)
  000154CD  76270FA8          mov     #270Fh, AR2
  000154D1  A9310047E2        mov     *(#word_8FC4), AR1  ; XREF OUT: 0x00008FC4:word_8FC4
  000154D6  1290A4            cmpu    AR1 == AR2, TC1
  000154D9  21                || nop
  000154DA  04643A            bcc     loc_15517, TC1  ; XREF OUT: 0x00015517:loc_15517
  000154DD  4019              add     #1, AR1
  000154DF  C9310047E2        mov     AR1, *(#word_8FC4)  ; XREF OUT: 0x00008FC4:word_8FC4
  000154E4  F03100060047E2    cmp     *(#word_8FC4) == #6, TC1  ; XREF OUT: 0x00008FC4:word_8FC4
  000154EB  047429            bcc     loc_15517, !TC1  ; XREF OUT: 0x00015517:loc_15517
  000154EE  A031004974        mov     *(#word_92E8), AC0  ; XREF OUT: 0x000092E8:word_92E8
  000154F3  AA310047EA        mov     *(#word_8FD4), AR2  ; XREF OUT: 0x00008FD4:word_8FD4
  000154F8  76800090          bfxtr   #8000h, AC0, AR1
  000154FC  32AA              abs     AR2
  000154FE  2409              add     AC0, AR1
  00015500  4449              sfts    AR1, #-1
  00015502  1298A0            cmp     AR1 >= AR2, TC1
  00015505  21                || nop
  00015506  9674              xcc     !TC1
  00015508  E631000047E3      mov     #0, *(#word_8FC6)  ; XREF OUT: 0x00008FC6:word_8FC6
  0001550E  9674              xcc     !TC1
  00015510  FB31270F0047E2    mov     #270Fh, *(#word_8FC4)  ; XREF OUT: 0x00008FC4:word_8FC4
loc_15517:
  ; XREF IN: 0x000154DA(Code_Near_Jump), 0x000154EB(Code_Near_Jump)
  00015517  A9310047E4        mov     *(#word_8FC8), AR1  ; XREF OUT: 0x00008FC8:word_8FC8
  0001551C  04094D            bcc     loc_1556C, AR1 == #0  ; XREF OUT: 0x0001556C:loc_1556C
  0001551F  3C1A              mov     #1, AR2
  00015521  1290A4            cmpu    AR1 == AR2, TC1
  00015524  21                || nop
  00015525  6664              bcc     loc_15533, TC1  ; XREF OUT: 0x00015533:loc_15533
  00015527  3C3A              mov     #3, AR2
  00015529  1290A4            cmpu    AR1 == AR2, TC1
  0001552C  21                || nop
  0001552D  04646F            bcc     loc_1559F, TC1  ; XREF OUT: 0x0001559F:loc_1559F
  00015530  06007C            b       loc_155AF  ; XREF OUT: 0x000155AF:loc_155AF
loc_15533:
  ; XREF IN: 0x00015525(Code_Near_Jump)
  00015533  AA31004975        mov     *(#word_92EA), AR2  ; XREF OUT: 0x000092EA:word_92EA
  00015538  A9310047E8        mov     *(#word_8FD0), AR1  ; XREF OUT: 0x00008FD0:word_8FD0
  0001553D  34AB              neg     AR2, AR3
  0001553F  12B890            cmp     AR3 >= AR1, TC1
  00015542  21                || nop
  00015543  046417            bcc     loc_1555D, TC1  ; XREF OUT: 0x0001555D:loc_1555D
  00015546  1294A0            cmp     AR1 < AR2, TC1
  00015549  21                || nop
  0001554A  9674              xcc     !TC1
  0001554C  E631040047E7      mov     #4, *(#word_8FCE)  ; XREF OUT: 0x00008FCE:word_8FCE
  00015552  9674              xcc     !TC1
  00015554  E631000047E8      mov     #0, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  0001555A  060052            b       loc_155AF  ; XREF OUT: 0x000155AF:loc_155AF
loc_1555D:
  ; XREF IN: 0x00015543(Code_Near_Jump)
  0001555D  E631020047E7      mov     #2, *(#word_8FCE)  ; XREF OUT: 0x00008FCE:word_8FCE
  00015563  E631000047E8      mov     #0, *(#word_8FD0)  ; XREF OUT: 0x00008FD0:word_8FD0
  00015569  060043            b       loc_155AF  ; XREF OUT: 0x000155AF:loc_155AF
loc_1556C:
  ; XREF IN: 0x0001551C(Code_Near_Jump)
  0001556C  A9310047E6        mov     *(#word_8FCC), AR1  ; XREF OUT: 0x00008FCC:word_8FCC
  00015571  AA310047EA        mov     *(#word_8FD4), AR2  ; XREF OUT: 0x00008FD4:word_8FD4
  00015576  1294A0            cmp     AR1 < AR2, TC1
  00015579  21                || nop
  0001557A  046411            bcc     loc_1558E, TC1  ; XREF OUT: 0x0001558E:loc_1558E
  0001557D  AA310047EC        mov     *(#word_8FD8), AR2  ; XREF OUT: 0x00008FD8:word_8FD8
  00015582  1298A0            cmp     AR1 >= AR2, TC1
  00015585  21                || nop
  00015586  046426            bcc     loc_155AF, TC1  ; XREF OUT: 0x000155AF:loc_155AF
  00015589  08FA7A            call    sub_15006  ; XREF OUT: 0x00015006:sub_15006
  0001558C  4A21              b       loc_155AF  ; XREF OUT: 0x000155AF:loc_155AF
loc_1558E:
  ; XREF IN: 0x0001557A(Code_Near_Jump)
  0001558E  AA310047EC        mov     *(#word_8FD8), AR2  ; XREF OUT: 0x00008FD8:word_8FD8
  00015593  12A890            cmp     AR2 >= AR1, TC1
  00015596  21                || nop
  00015597  046415            bcc     loc_155AF, TC1  ; XREF OUT: 0x000155AF:loc_155AF
  0001559A  08FA69            call    sub_15006  ; XREF OUT: 0x00015006:sub_15006
  0001559D  4A10              b       loc_155AF  ; XREF OUT: 0x000155AF:loc_155AF
loc_1559F:
  ; XREF IN: 0x0001552D(Code_Near_Jump)
  0001559F  A9310047E7        mov     *(#word_8FCE), AR1  ; XREF OUT: 0x00008FCE:word_8FCE
  000155A4  C9310047E4        mov     AR1, *(#word_8FC8)  ; XREF OUT: 0x00008FC8:word_8FC8
  000155A9  E631030047E7      mov     #3, *(#word_8FCE)  ; XREF OUT: 0x00008FCE:word_8FCE
loc_155AF:
  ; XREF IN: 0x00015168(Code_Near_Jump), 0x0001516C(Code_Near_Jump), 0x0001526D(Code_Near_Jump), 0x0001527F(Code_Near_Jump), 0x00015290(Code_Near_Jump), 0x0001531A(Code_Near_Jump), 0x00015530(Code_Near_Jump), 0x0001555A(Code_Near_Jump), ... (+5)
  000155AF  A8310047E4        mov     *(#word_8FC8), AR0  ; XREF OUT: 0x00008FC8:word_8FC8
  000155B4  6D1800C5          bcc     loc_1567D, AR0 != #0  ; XREF OUT: 0x0001567D:loc_1567D
  000155B8  A9310047EA        mov     *(#word_8FD4), AR1  ; XREF OUT: 0x00008FD4:word_8FD4
  000155BD  D731A90047E6      sub     *(#word_8FCC), AR1, AR2  ; XREF OUT: 0x00008FCC:word_8FCC
  000155C3  22AB              mov     AR2, AR3
  000155C5  AC310047EC        mov     *(#word_8FD8), AR4  ; XREF OUT: 0x00008FD8:word_8FD8
  000155CA  1294C0            cmp     AR1 < AR4, TC1
  000155CD  21                || nop
  000155CE  A031004974        mov     *(#word_92E8), AC0  ; XREF OUT: 0x000092E8:word_92E8
  000155D3  046417            bcc     loc_155ED, TC1  ; XREF OUT: 0x000155ED:loc_155ED
  000155D6  12C890            cmp     AR4 >= AR1, TC1
  000155D9  21                || nop
  000155DA  046414            bcc     loc_155F1, TC1  ; XREF OUT: 0x000155F1:loc_155F1
  000155DD  7B05DCBB          add     #5DCh, AR3
  000155E1  76FA2498          mov     #-5DCh, AR1
  000155E5  12A490            cmp     AR2 < AR1, TC1
  000155E8  21                || nop
  000155E9  6464              bcc     loc_155F3, TC1  ; XREF OUT: 0x000155F3:loc_155F3
  000155EB  4A0A              b       loc_155F7  ; XREF OUT: 0x000155F7:loc_155F7
loc_155ED:
  ; XREF IN: 0x000155D3(Code_Near_Jump)
  000155ED  7C05DCBB          sub     #5DCh, AR3
loc_155F1:
  ; XREF IN: 0x000155DA(Code_Near_Jump)
  000155F1  625B              bcc     loc_155F7, AR3 >= #0  ; XREF OUT: 0x000155F7:loc_155F7
loc_155F3:
  ; XREF IN: 0x000155E9(Code_Near_Jump)
  000155F3  4A02              b       loc_155F9  ; XREF OUT: 0x000155F9:loc_155F9
  000155F5  3D09              || mov #0, AR1
loc_155F7:
  ; XREF IN: 0x000155EB(Code_Near_Jump), 0x000155F1(Code_Near_Jump)
  000155F7  3C19              mov     #1, AR1
loc_155F9:
  ; XREF IN: 0x000155F3(Code_Near_Jump)
  000155F9  C9310047ED        mov     AR1, *(#word_8FDA)  ; XREF OUT: 0x00008FDA:word_8FDA
  000155FE  220A              mov     AC0, AR2
  00015600  76800090          bfxtr   #8000h, AC0, AR1
  00015604  24A9              add     AR2, AR1
  00015606  4449              sfts    AR1, #-1
  00015608  2294              mov     AR1, T0
  0001560A  3449              neg     T0, AR1
  0001560C  1298B0            cmp     AR1 >= AR3, TC1
  0001560F  21                || nop
  00015610  04642E            bcc     loc_15641, TC1  ; XREF OUT: 0x00015641:loc_15641
  00015613  12B840            cmp     AR3 >= T0, TC1
  00015616  21                || nop
  00015617  046423            bcc     loc_1563D, TC1  ; XREF OUT: 0x0001563D:loc_1563D
  0001561A  2209              mov     AC0, AR1
  0001561C  5290              mov     AR1, hi(AC0)
  0001561E  2291              mov     AR1, AC1
  00015620  79888900          mpyk    #-7777h, AC0
  00015624  100530            sfts    AC0, #-16
  00015627  2410              add     AC1, AC0
  00015629  10053D            sfts    AC0, #-3
  0001562C  105521            sfts    AC1, #-31
  0001562F  2610              sub     AC1, AC0
  00015631  25B4              || add AR3, T0
  00015633  2205              mov     AC0, T1
  00015635  6C0199E0          call    sub_199E0  ; XREF OUT: 0x000199E0:sub_199E0
  00015639  4A06              b       loc_15643  ; XREF OUT: 0x00015643:loc_15643
  0001563B  2340              || mov T0, AC0
loc_1563D:
  ; XREF IN: 0x00015617(Code_Near_Jump)
  0001563D  3CF0              mov     #0Fh, AC0
  0001563F  4A02              b       loc_15643  ; XREF OUT: 0x00015643:loc_15643
loc_15641:
  ; XREF IN: 0x00015610(Code_Near_Jump)
  00015641  3C00              mov     #0, AC0
loc_15643:
  ; XREF IN: 0x00015639(Code_Near_Jump), 0x0001563F(Code_Near_Jump)
  00015643  A1310047ED        mov     *(#word_8FDA), AC1  ; XREF OUT: 0x00008FDA:word_8FDA
  00015648  104108            or      AC0 << #8, AC1
  0001564B  C1310047ED        mov     AC1, *(#word_8FDA)  ; XREF OUT: 0x00008FDA:word_8FDA
  00015650  A931004970        mov     *(#word_92E0), AR1  ; XREF OUT: 0x000092E0:word_92E0
  00015655  182099            and     #20h, AR1, AR1
  00015658  DA31990047ED      or      *(#word_8FDA), AR1, AR1  ; XREF OUT: 0x00008FDA:word_8FDA
  0001565E  C9310047ED        mov     AR1, *(#word_8FDA)  ; XREF OUT: 0x00008FDA:word_8FDA
  00015663  A8310047E4        mov     *(#word_8FC8), AR0  ; XREF OUT: 0x00008FC8:word_8FC8
  00015668  A931004970        mov     *(#word_92E0), AR1  ; XREF OUT: 0x000092E0:word_92E0
  0001566D  188099            and     #80h, AR1, AR1
  00015670  DA31990047ED      or      *(#word_8FDA), AR1, AR1  ; XREF OUT: 0x00008FDA:word_8FDA
  00015676  C9310047ED        mov     AR1, *(#word_8FDA)  ; XREF OUT: 0x00008FDA:word_8FDA
  0001567B  3C16              mov     #1, T2
loc_1567D:
  ; XREF IN: 0x000155B4(Code_Near_Jump)
  0001567D  A9310047ED        mov     *(#word_8FDA), AR1  ; XREF OUT: 0x00008FDA:word_8FDA
  00015682  3C05              mov     #0, T1
  00015684  3C04              mov     #0, T0
  00015686  6C0167A6          call    sub_167A6  ; XREF OUT: 0x000167A6:sub_167A6
  0001568A  F73100010047E4    add     #1, *(#word_8FC8)  ; XREF OUT: 0x00008FC8:word_8FC8
  00015691  3CAA              mov     #0Ah, AR2
  00015693  A9310047E4        mov     *(#word_8FC8), AR1  ; XREF OUT: 0x00008FC8:word_8FC8
  00015698  1294A4            cmpu    AR1 < AR2, TC1
  0001569B  21                || nop
  0001569C  9674              xcc     !TC1
  0001569E  E631000047E4      mov     #0, *(#word_8FC8)  ; XREF OUT: 0x00008FC8:word_8FC8
  000156A4  2264              mov     T2, T0
  000156A6  4E05              aadd    #5, SP
  000156A8  50D4              popboth XAR5
  000156AA  5062              pop     T2
  000156AC  4804              ret
