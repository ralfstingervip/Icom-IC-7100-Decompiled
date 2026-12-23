; ============================================================================
; Function: sub_12EBC
; Address:  0x00012EBC - 0x00013355 (size=1177 bytes, chunks=1)
; Callers (1):
;   <- 0x000138DF (sub_138CF) [Code_Near_Call]
; Callees (3):
;   -> 0x00016499 (sub_16499) [Code_Near_Call]
;   -> 0x00012E99 (sub_12E99) [Code_Near_Call]
;   -> 0x00016A52 (sub_16A52) [Code_Near_Call]
; Strings referenced (2):
;   0x000000C0: '1.00-0000'
;   0x000000D4: '2.00-0000'
; ============================================================================

sub_12EBC:
  ; XREF IN: 0x000138DF(Code_Near_Call)
  00012EBC  5066              psh     T2
  00012EBE  5076              psh     T3
  00012EC0  50D5              pshboth XAR5
  00012EC2  6C016499          call    sub_16499  ; XREF OUT: 0x00016499:sub_16499
  00012EC6  6D140483          bcc     loc_1334D, T0 != #0  ; XREF OUT: 0x0001334D:loc_1334D
  00012ECA  A931004570        mov     *(#word_8AE0), AR1  ; XREF OUT: 0x00008AE0:word_8AE0
  00012ECF  6D09047A          bcc     loc_1334D, AR1 == #0  ; XREF OUT: 0x0001334D:loc_1334D
  00012ED3  A63100456C        mov     *(#word_8AD8), T2  ; XREF OUT: 0x00008AD8:word_8AD8
  00012ED8  6396              bcc     loc_12EE1, T2 != #0  ; XREF OUT: 0x00012EE1:loc_12EE1
  00012EDA  A63100456B        mov     *(#word_8AD6), T2  ; XREF OUT: 0x00008AD6:word_8AD6
  00012EDF  4A00              b       loc_12EE1  ; XREF OUT: 0x00012EE1:loc_12EE1
loc_12EE1:
  ; XREF IN: 0x00012ED8(Code_Near_Jump), 0x00012EDF(Code_Near_Jump), 0x00013335(Code_Near_Jump)
  00012EE1  2260              mov     T2, AC0
  00012EE3  2209              mov     AC0, AR1
  00012EE5  3DAA              || mov #0Ah, AR2
  00012EE7  12A894            cmpu    AR2 >= AR1, TC1
  00012EEA  21                || nop
  00012EEB  6D740427          bcc     loc_13316, !TC1  ; XREF OUT: 0x00013316:loc_13316
  00012EEF  5000              sftl    AC0, #1
  00012EF1  7DFFFF10          and     #0FFFFh, AC0, AC1
  00012EF5  7A00000A          mov     #0 << #16, AC0
  00012EF9  7E53E400          or      #53E4h, AC0, AC0
  00012EFD  2410              add     AC1, AC0
  00012EFF  900B              mov     AC0, XAR3
  00012F01  ED6108            mov     dbl(*AR3), AC0
  00012F04  9100              b       AC0
  00012F06  DC3190004570      btst    #9, *(#word_8AE0), TC1  ; XREF OUT: 0x00008AE0:word_8AE0
  00012F0C  3C09              mov     #0, AR1
  00012F0E  9EF4              xccpart !TC1
  00012F10  6D740404          bcc     loc_13318, !TC1  ; XREF OUT: 0x00013318:loc_13318
  00012F14  EC318E003F02      amar    *(#word_7E04), XAR0  ; XREF OUT: 0x00007E04:word_7E04
  00012F1A  A90D066E          mov     *AR0(#66Eh), AR1
  00012F1E  EC1292            bclr    @9, AR1
  00012F21  C90D066E          mov     AR1, *AR0(#66Eh)
  00012F25  145884            aadd    #58h, AR0
  00012F28  2364              || mov T2, T0
  00012F2A  08FF6C            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
  00012F2D  3C19              mov     #1, AR1
  00012F2F  0603E6            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  00012F32  DC3180004570      btst    #8, *(#word_8AE0), TC1  ; XREF OUT: 0x00008AE0:word_8AE0
  00012F38  047460            bcc     loc_12F9B, !TC1  ; XREF OUT: 0x00012F9B:loc_12F9B
  00012F3B  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00012F41  A96D066E          mov     *AR3(#66Eh), AR1
  00012F45  EC1092            bclr    @8, AR1
  00012F48  C96D066E          mov     AR1, *AR3(#66Eh)
  00012F4C  EC618E            amar    *AR3, XAR0
  00012F4F  A93100402E        mov     *(#word_805C), AR1  ; XREF OUT: 0x0000805C:word_805C
  00012F54  EC61AE            amar    *AR3, XAR2
  00012F57  144084            aadd    #40h, AR0
  00012F5A  144CA4            aadd    #4Ch, AR2
  00012F5D  3C3C              mov     #3, AR4
  00012F5F  1294C4            cmpu    AR1 < AR4, TC1
  00012F62  21                || nop
  00012F63  3C09              mov     #0, AR1
  00012F65  9EF4              xccpart !TC1
  00012F67  7DFFFF09          and     #0FFFFh, AR1, AC0
  00012F6B  104502            sfts    AC0, #2, AC1
  00012F6E  104303            add     AC0 << #3, AC1
  00012F71  90B0              mov     XAR3, AC0
  00012F73  2410              add     AC1, AC0
  00012F75  900B              mov     AC0, XAR3
  00012F77  B46F0107          amar    *+AR3(#107h)
  00012F7B  4C0B              rpt     #0Bh
  00012F7D  806514            mov     *AR3+, *AR2+
  00012F80  3C3A              mov     #3, AR2
  00012F82  4019              add     #1, AR1
  00012F84  1294A4            cmpu    AR1 < AR2, TC1
  00012F87  21                || nop
  00012F88  3C09              mov     #0, AR1
  00012F8A  9EF4              xccpart !TC1
  00012F8C  C93100402E        mov     AR1, *(#word_805C)  ; XREF OUT: 0x0000805C:word_805C
  00012F91  2264              mov     T2, T0
  00012F93  08FF03            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
  00012F96  06037D            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  00012F99  3D19              || mov #1, AR1
loc_12F9B:
  ; XREF IN: 0x00012F38(Code_Near_Jump)
  00012F9B  3C09              mov     #0, AR1
  00012F9D  060378            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  00012FA0  DC3170004570      btst    #7, *(#word_8AE0), TC1  ; XREF OUT: 0x00008AE0:word_8AE0
  00012FA6  3C09              mov     #0, AR1
  00012FA8  9EF4              xccpart !TC1
  00012FAA  6D74036A          bcc     loc_13318, !TC1  ; XREF OUT: 0x00013318:loc_13318
  00012FAE  EC318E003F02      amar    *(#word_7E04), XAR0  ; XREF OUT: 0x00007E04:word_7E04
  00012FB4  A90D066E          mov     *AR0(#66Eh), AR1
  00012FB8  EC0E92            bclr    @7, AR1
  00012FBB  C90D066E          mov     AR1, *AR0(#66Eh)
  00012FBF  144684            aadd    #46h, AR0
  00012FC2  2364              || mov T2, T0
  00012FC4  08FED2            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
  00012FC7  3C19              mov     #1, AR1
  00012FC9  06034C            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  00012FCC  2264              mov     T2, T0
  00012FCE  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00012FD4  DC6D60066E        btst    #6, *AR3(#66Eh), TC1
  00012FD9  047451            bcc     loc_1302D, !TC1  ; XREF OUT: 0x0001302D:loc_1302D
  00012FDC  3C89              mov     #8, AR1
  00012FDE  A731004538        mov     *(#word_8A70), T3  ; XREF OUT: 0x00008A70:word_8A70
  00012FE3  127494            cmpu    T3 < AR1, TC1
  00012FE6  21                || nop
  00012FE7  3C07              mov     #0, T3
  00012FE9  9EF4              xccpart !TC1
  00012FEB  5270              mov     T3, hi(AC0)
  00012FED  100700            sftl    AC0, #0
  00012FF0  7900A110          mpyk    #0A1h, AC0, AC1
  00012FF4  90B0              mov     XAR3, AC0
  00012FF6  2410              add     AC1, AC0
  00012FF8  900B              mov     AC0, XAR3
  00012FFA  B46F012D          amar    *+AR3(#12Dh)
  00012FFE  90B0              mov     XAR3, AC0
  00013000  9008              mov     AC0, XAR0
  00013002  08FE94            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
  00013005  3C89              mov     #8, AR1
  00013007  4017              add     #1, T3
  00013009  127494            cmpu    T3 < AR1, TC1
  0001300C  21                || nop
  0001300D  3C07              mov     #0, T3
  0001300F  9EF4              xccpart !TC1
  00013011  A931004537        mov     *(#word_8A6E), AR1  ; XREF OUT: 0x00008A6E:word_8A6E
  00013016  129C74            cmpu    AR1 != T3, TC1
  00013019  21                || nop
  0001301A  9674              xcc     !TC1
  0001301C  F431FFBF004570    and     #0FFBFh, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013023  C731004538        mov     T3, *(#word_8A70)  ; XREF OUT: 0x00008A70:word_8A70
  00013028  0602EB            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  0001302B  3D19              || mov #1, AR1
loc_1302D:
  ; XREF IN: 0x00012FD9(Code_Near_Jump)
  0001302D  3C09              mov     #0, AR1
  0001302F  0602E6            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  00013032  DC31E0004570      btst    #0Eh, *(#word_8AE0), TC1  ; XREF OUT: 0x00008AE0:word_8AE0
  00013038  3C09              mov     #0, AR1
  0001303A  9EF4              xccpart !TC1
  0001303C  6D7402D8          bcc     loc_13318, !TC1  ; XREF OUT: 0x00013318:loc_13318
  00013040  EC318E003F02      amar    *(#word_7E04), XAR0  ; XREF OUT: 0x00007E04:word_7E04
  00013046  A90D066E          mov     *AR0(#66Eh), AR1
  0001304A  EC1C92            bclr    @0Eh, AR1
  0001304D  C90D066E          mov     AR1, *AR0(#66Eh)
  00013051  146084            aadd    #60h, AR0
  00013054  2364              || mov T2, T0
  00013056  08FE40            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
  00013059  3C19              mov     #1, AR1
  0001305B  0602BA            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  0001305E  2264              mov     T2, T0
  00013060  DC3150004570      btst    #5, *(#word_8AE0), TC1  ; XREF OUT: 0x00008AE0:word_8AE0
  00013066  3C09              mov     #0, AR1
  00013068  9EF4              xccpart !TC1
  0001306A  6D7402AA          bcc     loc_13318, !TC1  ; XREF OUT: 0x00013318:loc_13318
  0001306E  EC31AE003F02      amar    *(#word_7E04), XAR2  ; XREF OUT: 0x00007E04:word_7E04
  00013074  A94D066E          mov     *AR2(#66Eh), AR1
  00013078  EC0A92            bclr    @5, AR1
  0001307B  C94D066E          mov     AR1, *AR2(#66Eh)
  0001307F  EC41BE            amar    *AR2, XAR3
  00013082  1408B4            aadd    #8, AR3
  00013085  EC61DE            amar    *AR3, XAR5
  00013088  EC41BE            amar    *AR2, XAR3
  0001308B  1407B4            aadd    #7, AR3
  0001308E  EC418E            amar    *AR2, XAR0
  00013091  170019            || mov #1, BRC0
  00013094  140384            aadd    #3, AR0
  00013097  1402A4            aadd    #2, AR2
  0001309A  0F000E            || rptb loc_130AB  ; XREF OUT: 0x000130AB:loc_130AB
  0001309D  AC4F0001          mov     *+AR2(#1), AR4
  000130A1  A96F0001          mov     *+AR3(#1), AR1
  000130A5  129CC0            cmp     AR1 != AR4, TC1
  000130A8  21                || nop
  000130A9  63E4              bcc     loc_130B2, TC1  ; XREF OUT: 0x000130B2:loc_130B2
loc_130AB:
  ; XREF IN: 0x0001309A(Data_Informational)
  000130AB  20                nop
  000130AC  129CC0            cmp     AR1 != AR4, TC1
  000130AF  21                || nop
  000130B0  6774              bcc     loc_130C0, !TC1  ; XREF OUT: 0x000130C0:loc_130C0
loc_130B2:
  ; XREF IN: 0x000130A9(Code_Near_Jump)
  000130B2  EC01AE            amar    *AR0, XAR2
  000130B5  ECA1BE            amar    *AR5, XAR3
  000130B8  4D01              || rpt #1
  000130BA  804594            mov     *AR2+, *AR3+
  000130BD  08FDD9            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
loc_130C0:
  ; XREF IN: 0x000130B0(Code_Near_Jump)
  000130C0  3C19              mov     #1, AR1
  000130C2  060253            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  000130C5  2264              mov     T2, T0
  000130C7  DC3140004570      btst    #4, *(#word_8AE0), TC1  ; XREF OUT: 0x00008AE0:word_8AE0
  000130CD  047451            bcc     loc_13121, !TC1  ; XREF OUT: 0x00013121:loc_13121
  000130D0  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  000130D6  A96D066E          mov     *AR3(#66Eh), AR1
  000130DA  EC0892            bclr    @4, AR1
  000130DD  C96D066E          mov     AR1, *AR3(#66Eh)
  000130E1  A73100402E        mov     *(#word_805C), T3  ; XREF OUT: 0x0000805C:word_805C
  000130E6  3C39              mov     #3, AR1
  000130E8  127494            cmpu    T3 < AR1, TC1
  000130EB  21                || nop
  000130EC  3C07              mov     #0, T3
  000130EE  9EF4              xccpart !TC1
  000130F0  7DFFFF07          and     #0FFFFh, T3, AC0
  000130F4  104502            sfts    AC0, #2, AC1
  000130F7  104303            add     AC0 << #3, AC1
  000130FA  90B0              mov     XAR3, AC0
  000130FC  2410              add     AC1, AC0
  000130FE  900B              mov     AC0, XAR3
  00013100  B46F0107          amar    *+AR3(#107h)
  00013104  90B0              mov     XAR3, AC0
  00013106  9008              mov     AC0, XAR0
  00013108  08FD8E            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
  0001310B  3C39              mov     #3, AR1
  0001310D  4017              add     #1, T3
  0001310F  127494            cmpu    T3 < AR1, TC1
  00013112  21                || nop
  00013113  3C07              mov     #0, T3
  00013115  9EF4              xccpart !TC1
  00013117  C73100402E        mov     T3, *(#word_805C)  ; XREF OUT: 0x0000805C:word_805C
  0001311C  0601F7            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  0001311F  3D19              || mov #1, AR1
loc_13121:
  ; XREF IN: 0x000130CD(Code_Near_Jump)
  00013121  3C09              mov     #0, AR1
  00013123  0601F2            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  00013126  DC3130004570      btst    #3, *(#word_8AE0), TC1  ; XREF OUT: 0x00008AE0:word_8AE0
  0001312C  047438            bcc     loc_13167, !TC1  ; XREF OUT: 0x00013167:loc_13167
  0001312F  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00013135  A96D066E          mov     *AR3(#66Eh), AR1
  00013139  EC0692            bclr    @3, AR1
  0001313C  C931004570        mov     AR1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013141  AA7F              mov     *(AR3-T0B), AR2
  00013143  A975              mov     *(AR3-T1), AR1
  00013145  12A090            cmp     AR2 == AR1, TC1
  00013148  21                || nop
  00013149  046416            bcc     loc_13162, TC1  ; XREF OUT: 0x00013162:loc_13162
  0001314C  EC618E            amar    *AR3, XAR0
  0001314F  1407B4            aadd    #7, AR3
  00013152  140284            aadd    #2, AR0
  00013155  EC01AE            amar    *AR0, XAR2
  00013158  4D00              || rpt #0
  0001315A  804594            mov     *AR2+, *AR3+
  0001315D  2264              mov     T2, T0
  0001315F  08FD37            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
loc_13162:
  ; XREF IN: 0x00013149(Code_Near_Jump)
  00013162  0601B1            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  00013165  3D19              || mov #1, AR1
loc_13167:
  ; XREF IN: 0x0001312C(Code_Near_Jump)
  00013167  3C09              mov     #0, AR1
  00013169  0601AC            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  0001316C  DC3120004570      btst    #2, *(#word_8AE0), TC1  ; XREF OUT: 0x00008AE0:word_8AE0
  00013172  3C09              mov     #0, AR1
  00013174  9EF4              xccpart !TC1
  00013176  6D74019E          bcc     loc_13318, !TC1  ; XREF OUT: 0x00013318:loc_13318
  0001317A  EC318E003F02      amar    *(#word_7E04), XAR0  ; XREF OUT: 0x00007E04:word_7E04
  00013180  A90D066E          mov     *AR0(#66Eh), AR1
  00013184  EC0492            bclr    @2, AR1
  00013187  C90D066E          mov     AR1, *AR0(#66Eh)
  0001318B  141684            aadd    #16h, AR0
  0001318E  2364              || mov T2, T0
  00013190  08FD06            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
  00013193  3C19              mov     #1, AR1
  00013195  060180            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  00013198  2264              mov     T2, T0
  0001319A  DC3110004570      btst    #1, *(#word_8AE0), TC1  ; XREF OUT: 0x00008AE0:word_8AE0
  000131A0  6D740088          bcc     loc_1322C, !TC1  ; XREF OUT: 0x0001322C:loc_1322C
  000131A4  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  000131AA  DC6D00066F        btst    #0, *AR3(#66Fh), TC1
  000131AF  04645A            bcc     loc_1320C, TC1  ; XREF OUT: 0x0001320C:loc_1320C
  000131B2  A96D066E          mov     *AR3(#66Eh), AR1
  000131B6  EC0292            bclr    @1, AR1
  000131B9  C96D066E          mov     AR1, *AR3(#66Eh)
  000131BD  EC61CE            amar    *AR3, XAR4
  000131C0  EC61AE            amar    *AR3, XAR2
  000131C3  1404C4            aadd    #4, AR4
  000131C6  1405A4            aadd    #5, AR2
  000131C9  EC619E            amar    *AR3, XAR1
  000131CC  170019            || mov #1, BRC0
  000131CF  B425              amar    *AR1-
  000131D1  0F000E            || rptb loc_131E2  ; XREF OUT: 0x000131E2:loc_131E2
  000131D4  A72F0001          mov     *+AR1(#1), T3
  000131D8  A58F0001          mov     *+AR4(#1), T1
  000131DC  125C70            cmp     T1 != T3, TC1
  000131DF  21                || nop
  000131E0  67E4              bcc     loc_131F1, TC1  ; XREF OUT: 0x000131F1:loc_131F1
loc_131E2:
  ; XREF IN: 0x000131D1(Data_Informational)
  000131E2  20                nop
  000131E3  125C70            cmp     T1 != T3, TC1
  000131E6  21                || nop
  000131E7  6464              bcc     loc_131F1, TC1  ; XREF OUT: 0x000131F1:loc_131F1
  000131E9  DC6D10066F        btst    #1, *AR3(#66Fh), TC1
  000131EE  047436            bcc     loc_13227, !TC1  ; XREF OUT: 0x00013227:loc_13227
loc_131F1:
  ; XREF IN: 0x000131E0(Code_Near_Jump), 0x000131E7(Code_Near_Jump)
  000131F1  4C01              rpt     #1
  000131F3  806514            mov     *AR3+, *AR2+
  000131F6  EC318E003F02      amar    *(#word_7E04), XAR0  ; XREF OUT: 0x00007E04:word_7E04
  000131FC  A90D066F          mov     *AR0(#66Fh), AR1
  00013200  EC0292            bclr    @1, AR1
  00013203  C90D066F          mov     AR1, *AR0(#66Fh)
  00013207  08FC8F            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
  0001320A  4A1B              b       loc_13227  ; XREF OUT: 0x00013227:loc_13227
loc_1320C:
  ; XREF IN: 0x000131AF(Code_Near_Jump)
  0001320C  EC318E003F02      amar    *(#word_7E04), XAR0  ; XREF OUT: 0x00007E04:word_7E04
  00013212  A90D066F          mov     *AR0(#66Fh), AR1
  00013216  EC0092            bclr    @0, AR1
  00013219  C90D066F          mov     AR1, *AR0(#66Fh)
  0001321D  08FC79            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
  00013220  F431FFFB003F02    and     #0FFFBh, *(#word_7E04)  ; XREF OUT: 0x00007E04:word_7E04
loc_13227:
  ; XREF IN: 0x000131EE(Code_Near_Jump), 0x0001320A(Code_Near_Jump)
  00013227  0600EC            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  0001322A  3D19              || mov #1, AR1
loc_1322C:
  ; XREF IN: 0x000131A0(Code_Near_Jump)
  0001322C  3C09              mov     #0, AR1
  0001322E  0600E7            b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
  00013231  DC3100004570      btst    #0, *(#word_8AE0), TC1  ; XREF OUT: 0x00008AE0:word_8AE0
  00013237  3C09              mov     #0, AR1
  00013239  9EF4              xccpart !TC1
  0001323B  6D7400D9          bcc     loc_13318, !TC1  ; XREF OUT: 0x00013318:loc_13318
  0001323F  EC31DE003F02      amar    *(#word_7E04), XAR5  ; XREF OUT: 0x00007E04:word_7E04
  00013245  A9AD066E          mov     *AR5(#66Eh), AR1
  00013249  EC0092            bclr    @0, AR1
  0001324C  C931004570        mov     AR1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013251  EC31BE000060      amar    *(#g_dv_dsp_ver_1), XAR3; DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C0:g_dv_dsp_ver_1
  00013257  A961              mov     *AR3, AR1
  00013259  180F09            and     #0Fh, AR1, AC0
  0001325C  C0AD000A          mov     AC0, *AR5(#0Ah)
  00013260  A977              mov     *AR3(T1), AR1
  00013262  A075              mov     *(AR3-T1), AC0
  00013264  10070C            sftl    AC0, #12
  00013267  190F99            || and #0Fh, AR1, AR1
  0001326A  76FF00A0          bfxtr   #0FF00h, AC0, AR2
  0001326E  249A              add     AR1, AR2
  00013270  CAAD000B          mov     AR2, *AR5(#0Bh)
  00013274  A97D              mov     *(AR3+T0B), AR1
  00013276  A07B              mov     -AR3, AC0
  00013278  10070C            sftl    AC0, #12
  0001327B  190F99            || and #0Fh, AR1, AR1
  0001327E  76FF00A0          bfxtr   #0FF00h, AC0, AR2
  00013282  249A              add     AR1, AR2
  00013284  CAAD000C          mov     AR2, *AR5(#0Ch)
  00013288  A96D0008          mov     *AR3(#8), AR1
  0001328C  A07F              mov     *(AR3-T0B), AC0
  0001328E  10070C            sftl    AC0, #12
  00013291  190F99            || and #0Fh, AR1, AR1
  00013294  76FF00A0          bfxtr   #0FF00h, AC0, AR2
  00013298  249A              add     AR1, AR2
  0001329A  CAAD000D          mov     AR2, *AR5(#0Dh)
  0001329E  EC31BE00006A      amar    *(#g_dv_dsp_ver_2), XAR3; DV DSP version string 2 (UTF-16BE): '2.00-0000'  ; XREF OUT: 0x000000D4:g_dv_dsp_ver_2
  000132A4  A961              mov     *AR3, AR1
  000132A6  180F09            and     #0Fh, AR1, AC0
  000132A9  C0AD000E          mov     AC0, *AR5(#0Eh)
  000132AD  A977              mov     *AR3(T1), AR1
  000132AF  A075              mov     *(AR3-T1), AC0
  000132B1  10070C            sftl    AC0, #12
  000132B4  190F99            || and #0Fh, AR1, AR1
  000132B7  76FF00A0          bfxtr   #0FF00h, AC0, AR2
  000132BB  249A              add     AR1, AR2
  000132BD  CAAD000F          mov     AR2, *AR5(#0Fh)
  000132C1  A97D              mov     *(AR3+T0B), AR1
  000132C3  A07B              mov     -AR3, AC0
  000132C5  10070C            sftl    AC0, #12
  000132C8  190F99            || and #0Fh, AR1, AR1
  000132CB  76FF00A0          bfxtr   #0FF00h, AC0, AR2
  000132CF  249A              add     AR1, AR2
  000132D1  CAAD0010          mov     AR2, *AR5(#10h)
  000132D5  A96D0008          mov     *AR3(#8), AR1
  000132D9  A07F              mov     *(AR3-T0B), AC0
  000132DB  10070C            sftl    AC0, #12
  000132DE  190F99            || and #0Fh, AR1, AR1
  000132E1  76FF00A0          bfxtr   #0FF00h, AC0, AR2
  000132E5  249A              add     AR1, AR2
  000132E7  CAAD0011          mov     AR2, *AR5(#11h)
  000132EB  6C016A52          call    sub_16A52  ; XREF OUT: 0x00016A52:sub_16A52
  000132EF  A903              mov     *AR0+, AR1
  000132F1  C9AD0012          mov     AR1, *AR5(#12h)
  000132F5  A903              mov     *AR0+, AR1
  000132F7  C9AD0013          mov     AR1, *AR5(#13h)
  000132FB  A903              mov     *AR0+, AR1
  000132FD  C9AD0014          mov     AR1, *AR5(#14h)
  00013301  A901              mov     *AR0, AR1
  00013303  C9AD0015          mov     AR1, *AR5(#15h)
  00013307  ECA18E            amar    *AR5, XAR0
  0001330A  140A84            aadd    #0Ah, AR0
  0001330D  2364              || mov T2, T0
  0001330F  08FB87            call    sub_12E99  ; XREF OUT: 0x00012E99:sub_12E99
  00013312  3C19              mov     #1, AR1
  00013314  4A02              b       loc_13318  ; XREF OUT: 0x00013318:loc_13318
loc_13316:
  ; XREF IN: 0x00012EEB(Code_Near_Jump)
  00013316  3C09              mov     #0, AR1
loc_13318:
  ; XREF IN: 0x00012F10(Code_Near_Jump), 0x00012F2F(Code_Near_Jump), 0x00012F96(Code_Near_Jump), 0x00012F9D(Code_Near_Jump), 0x00012FAA(Code_Near_Jump), 0x00012FC9(Code_Near_Jump), 0x00013028(Code_Near_Jump), 0x0001302F(Code_Near_Jump), ... (+14)
  00013318  3CFA              mov     #0Fh, AR2
  0001331A  4016              add     #1, T2
  0001331C  1264A4            cmpu    T2 < AR2, TC1
  0001331F  21                || nop
  00013320  3C06              mov     #0, T2
  00013322  9EF4              xccpart !TC1
  00013324  3C1A              mov     #1, AR2
  00013326  1290A4            cmpu    AR1 == AR2, TC1
  00013329  21                || nop
  0001332A  66E4              bcc     loc_13339, TC1  ; XREF OUT: 0x00013339:loc_13339
  0001332C  A93100456B        mov     *(#word_8AD6), AR1  ; XREF OUT: 0x00008AD6:word_8AD6
  00013331  126C94            cmpu    T2 != AR1, TC1
  00013334  21                || nop
  00013335  6D64FBA8          bcc     loc_12EE1, TC1  ; XREF OUT: 0x00012EE1:loc_12EE1
loc_13339:
  ; XREF IN: 0x0001332A(Code_Near_Jump)
  00013339  A93100456C        mov     *(#word_8AD8), AR1  ; XREF OUT: 0x00008AD8:word_8AD8
  0001333E  9609              xcc     AR1 == #0
  00013340  C63100456B        mov     T2, *(#word_8AD6)  ; XREF OUT: 0x00008AD6:word_8AD6
  00013345  9619              xcc     AR1 != #0
  00013347  E6310000456C      mov     #0, *(#word_8AD8)  ; XREF OUT: 0x00008AD8:word_8AD8
loc_1334D:
  ; XREF IN: 0x00012EC6(Code_Near_Jump), 0x00012ECF(Code_Near_Jump)
  0001334D  50D4              popboth XAR5
  0001334F  5072              pop     T3
  00013351  5062              pop     T2
  00013353  4804              ret
