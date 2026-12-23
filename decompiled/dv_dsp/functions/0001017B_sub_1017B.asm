; ============================================================================
; Function: sub_1017B
; Address:  0x0001017B - 0x00010ABE (size=2371 bytes, chunks=1)
; Callers (1):
;   <- 0x00015807 (sub_157E1) [Code_Near_Call]
; Callees (2):
;   -> 0x0001010E (sub_1010E) [Code_Near_Call]
;   -> 0x00010133 (sub_10133) [Code_Near_Call]
; ============================================================================

sub_1017B:
  ; XREF IN: 0x00015807(Code_Near_Call)
  0001017B  5066              psh     T2
  0001017D  50D5              pshboth XAR5
  0001017F  20                nop
  00010180  20                nop
  00010181  4EFF              aadd    #-1, SP
  00010183  EC01DE            amar    *AR0, XAR5
  00010186  3CDA              mov     #0Dh, AR2
  00010188  AB310047A8        mov     *(#word_8F50), AR3  ; XREF OUT: 0x00008F50:word_8F50
  0001018D  7C00029B          sub     #2, AR3, AR1
  00010191  12A894            cmpu    AR2 >= AR1, TC1
  00010194  21                || nop
  00010195  04741B            bcc     loc_101B3, !TC1  ; XREF OUT: 0x000101B3:loc_101B3
  00010198  7C00029B          sub     #2, AR3, AR1
  0001019C  7A00000A          mov     #0 << #16, AC0
  000101A0  5190              || sftl AR1, #1
  000101A2  7E53C800          or      #53C8h, AC0, AC0
  000101A6  7DFFFF19          and     #0FFFFh, AR1, AC1
  000101AA  2410              add     AC1, AC0
  000101AC  900B              mov     AC0, XAR3
  000101AE  ED6108            mov     dbl(*AR3), AC0
  000101B1  9100              b       AC0
loc_101B3:
  ; XREF IN: 0x00010195(Code_Near_Jump)
  000101B3  E631000047A9      mov     #0, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  000101B9  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  000101BF  0608EB            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  000101C2  DC31000047AD      btst    #0, *(#word_8F5A), TC1  ; XREF OUT: 0x00008F5A:word_8F5A
  000101C8  6D74008B          bcc     loc_10257, !TC1  ; XREF OUT: 0x00010257:loc_10257
  000101CC  7A00000A          mov     #0 << #16, AC0
  000101D0  DF3115004738      mov     uns(*(#word_8E70)), AC1  ; XREF OUT: 0x00008E70:word_8E70
  000101D6  7E459B00          or      #459Bh, AC0, AC0
  000101DA  2410              add     AC1, AC0
  000101DC  900B              mov     AC0, XAR3
  000101DE  A961              mov     *AR3, AR1
  000101E0  C931004736        mov     AR1, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  000101E5  7DFFFF09          and     #0FFFFh, AR1, AC0
  000101E9  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  000101EE  3495              neg     AR1, T1
  000101F0  EC318E00479A      amar    *(#word_8F34), XAR0  ; XREF OUT: 0x00008F34:word_8F34
  000101F6  5C05              sfts    AC0, T1
  000101F8  180140            and     #1, AC0, T0
  000101FB  08FF10            call    sub_1010E  ; XREF OUT: 0x0001010E:sub_1010E
  000101FE  3C8A              mov     #8, AR2
  00010200  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  00010205  4019              add     #1, AR1
  00010207  129CA4            cmpu    AR1 != AR2, TC1
  0001020A  21                || nop
  0001020B  046442            bcc     loc_10250, TC1  ; XREF OUT: 0x00010250:loc_10250
  0001020E  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010214  A931004738        mov     *(#word_8E70), AR1  ; XREF OUT: 0x00008E70:word_8E70
  00010219  4019              add     #1, AR1
  0001021B  C931004738        mov     AR1, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  00010220  3CCA              mov     #0Ch, AR2
  00010222  129CA4            cmpu    AR1 != AR2, TC1
  00010225  21                || nop
  00010226  046436            bcc     loc_1025F, TC1  ; XREF OUT: 0x0001025F:loc_1025F
  00010229  E63100004738      mov     #0, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  0001022F  A93100479D        mov     *(#word_8F3A), AR1  ; XREF OUT: 0x00008F3A:word_8F3A
  00010234  041911            bcc     loc_10248, AR1 != #0  ; XREF OUT: 0x00010248:loc_10248
  00010237  DC31000047AD      btst    #0, *(#word_8F5A), TC1  ; XREF OUT: 0x00008F5A:word_8F5A
  0001023D  9674              xcc     !TC1
  0001023F  E6310C0047A8      mov     #0Ch, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010245  047417            bcc     loc_1025F, !TC1  ; XREF OUT: 0x0001025F:loc_1025F
loc_10248:
  ; XREF IN: 0x00010234(Code_Near_Jump)
  00010248  E631020047AD      mov     #2, *(#word_8F5A)  ; XREF OUT: 0x00008F5A:word_8F5A
  0001024E  4A0F              b       loc_1025F  ; XREF OUT: 0x0001025F:loc_1025F
loc_10250:
  ; XREF IN: 0x0001020B(Code_Near_Jump)
  00010250  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010255  4A08              b       loc_1025F  ; XREF OUT: 0x0001025F:loc_1025F
loc_10257:
  ; XREF IN: 0x000101C8(Code_Near_Jump)
  00010257  E631010047AA      mov     #1, *(#word_8F54)  ; XREF OUT: 0x00008F54:word_8F54
  0001025D  3C04              mov     #0, T0
loc_1025F:
  ; XREF IN: 0x00010226(Code_Near_Jump), 0x00010245(Code_Near_Jump), 0x0001024E(Code_Near_Jump), 0x00010255(Code_Near_Jump)
  0001025F  C4310047A9        mov     T0, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  00010264  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  0001026A  060840            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  0001026D  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  00010272  4019              add     #1, AR1
  00010274  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010279  3C2A              mov     #2, AR2
  0001027B  129CA4            cmpu    AR1 != AR2, TC1
  0001027E  21                || nop
  0001027F  9674              xcc     !TC1
  00010281  E631010047AB      mov     #1, *(#word_8F56)  ; XREF OUT: 0x00008F56:word_8F56
  00010287  9674              xcc     !TC1
  00010289  E631000047A8      mov     #0, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  0001028F  E6310F0047A9      mov     #0Fh, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  00010295  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  0001029B  06080F            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  0001029E  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  000102A3  7C000F59          sub     #0Fh, AR1, T1
  000102A7  76135E08          mov     #135Eh, AC0
  000102AB  5C05              sfts    AC0, T1
  000102AD  1801B0            and     #1, AC0, AR3
  000102B0  3CFA              mov     #0Fh, AR2
  000102B2  4019              add     #1, AR1
  000102B4  12A494            cmpu    AR2 < AR1, TC1
  000102B7  21                || nop
  000102B8  9674              xcc     !TC1
  000102BA  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  000102BF  9664              xcc     TC1
  000102C1  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  000102C7  9664              xcc     TC1
  000102C9  E6310E0047A8      mov     #0Eh, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  000102CF  CB310047A9        mov     AR3, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  000102D4  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  000102DA  0607D0            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  000102DD  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  000102E2  4019              add     #1, AR1
  000102E4  1801B9            and     #1, AR1, AR3
  000102E7  760020A8          mov     #20h, AR2
  000102EB  1290A4            cmpu    AR1 == AR2, TC1
  000102EE  21                || nop
  000102EF  9674              xcc     !TC1
  000102F1  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  000102F6  9664              xcc     TC1
  000102F8  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  000102FE  9664              xcc     TC1
  00010300  E6310D0047A8      mov     #0Dh, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010306  CB310047A9        mov     AR3, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  0001030B  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  00010311  060799            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  00010314  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  00010319  7AAAB40A          mov     #-554Ch << #16, AC0
  0001031D  7C001F59          sub     #1Fh, AR1, T1
  00010321  7E680000          or      #6800h, AC0, AC0
  00010325  5C04              sftl    AC0, T1
  00010327  1801B0            and     #1, AC0, AR3
  0001032A  760018A8          mov     #18h, AR2
  0001032E  4019              add     #1, AR1
  00010330  1290A4            cmpu    AR1 == AR2, TC1
  00010333  21                || nop
  00010334  9674              xcc     !TC1
  00010336  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  0001033B  047418            bcc     loc_10356, !TC1  ; XREF OUT: 0x00010356:loc_10356
  0001033E  E6310000479C      mov     #0, *(#word_8F38)  ; XREF OUT: 0x00008F38:word_8F38
  00010344  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  0001034A  E63100004738      mov     #0, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  00010350  E631060047A8      mov     #6, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
loc_10356:
  ; XREF IN: 0x0001033B(Code_Near_Jump)
  00010356  CB310047A9        mov     AR3, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  0001035B  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  00010361  060749            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  00010364  A031004736        mov     *(#word_8E6C), AC0  ; XREF OUT: 0x00008E6C:word_8E6C
  00010369  180140            and     #1, AC0, T0
  0001036C  7601FE90          bfxtr   #1FEh, AC0, AR1
  00010370  C931004736        mov     AR1, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  00010375  EC318E00479A      amar    *(#word_8F34), XAR0  ; XREF OUT: 0x00008F34:word_8F34
  0001037B  08FD90            call    sub_1010E  ; XREF OUT: 0x0001010E:sub_1010E
  0001037E  3C8A              mov     #8, AR2
  00010380  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  00010385  4019              add     #1, AR1
  00010387  129CA4            cmpu    AR1 != AR2, TC1
  0001038A  21                || nop
  0001038B  6D64008F          bcc     loc_1041E, TC1  ; XREF OUT: 0x0001041E:loc_1041E
  0001038F  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010395  AA3100473A        mov     *(#word_8E74), AR2  ; XREF OUT: 0x00008E74:word_8E74
  0001039A  A931004738        mov     *(#word_8E70), AR1  ; XREF OUT: 0x00008E70:word_8E70
  0001039F  7B0003B9          add     #3, AR1, AR3
  000103A3  9E8A              xccpart AR2 == #0
  000103A5  18FF0B            and     #0FFh, AR3, AC0
  000103A8  961A              xcc     AR2 != #0
  000103AA  A931004738        mov     *(#word_8E70), AR1  ; XREF OUT: 0x00008E70:word_8E70
  000103AF  18FF09            and     #0FFh, AR1, AC0
  000103B2  9E9A              xccpart AR2 != #0
  000103B4  A53100479C        mov     *(#word_8F38), T1  ; XREF OUT: 0x00008F38:word_8F38
  000103B9  1E0506            mack    T1, #5, AC0
  000103BC  18FF00            and     #0FFh, AC0, AC0
  000103BF  4019              add     #1, AR1
  000103C1  C931004738        mov     AR1, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  000103C6  3C3B              mov     #3, AR3
  000103C8  129CB4            cmpu    AR1 != AR3, TC1
  000103CB  21                || nop
  000103CC  046421            bcc     loc_103F0, TC1  ; XREF OUT: 0x000103F0:loc_103F0
  000103CF  960A              xcc     AR2 == #0
  000103D1  E6310000473C      mov     #0, *(#word_8E78)  ; XREF OUT: 0x00008E78:word_8E78
  000103D7  7B000195          add     #1, T1, AR1
  000103DB  960A              xcc     AR2 == #0
  000103DD  C93100479C        mov     AR1, *(#word_8F38)  ; XREF OUT: 0x00008F38:word_8F38
  000103E2  E63100004738      mov     #0, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  000103E8  E631060047A8      mov     #6, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  000103EE  4A33              b       loc_10423  ; XREF OUT: 0x00010423:loc_10423
loc_103F0:
  ; XREF IN: 0x000103CC(Code_Near_Jump)
  000103F0  760029A8          mov     #29h, AR2
  000103F4  2309              || mov AC0, AR1
  000103F6  1294A4            cmpu    AR1 < AR2, TC1
  000103F9  21                || nop
  000103FA  9674              xcc     !TC1
  000103FC  E63166004736      mov     #66h, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  00010402  04741E            bcc     loc_10423, !TC1  ; XREF OUT: 0x00010423:loc_10423
  00010405  7DFFFF10          and     #0FFFFh, AC0, AC1
  00010409  7A00000A          mov     #0 << #16, AC0
  0001040D  7E457200          or      #4572h, AC0, AC0
  00010411  2410              add     AC1, AC0
  00010413  900B              mov     AC0, XAR3
  00010415  A961              mov     *AR3, AR1
  00010417  C931004736        mov     AR1, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  0001041C  4A05              b       loc_10423  ; XREF OUT: 0x00010423:loc_10423
loc_1041E:
  ; XREF IN: 0x0001038B(Code_Near_Jump)
  0001041E  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
loc_10423:
  ; XREF IN: 0x000103EE(Code_Near_Jump), 0x00010402(Code_Near_Jump), 0x0001041C(Code_Near_Jump)
  00010423  C4310047A9        mov     T0, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  00010428  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  0001042E  06067C            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  00010431  E63166004736      mov     #66h, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  00010437  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  0001043C  76006608          mov     #66h, AC0
  00010440  3595              || neg AR1, T1
  00010442  EC318E00479A      amar    *(#word_8F34), XAR0  ; XREF OUT: 0x00008F34:word_8F34
  00010448  5C05              sfts    AC0, T1
  0001044A  180140            and     #1, AC0, T0
  0001044D  08FCBE            call    sub_1010E  ; XREF OUT: 0x0001010E:sub_1010E
  00010450  3C8A              mov     #8, AR2
  00010452  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  00010457  4019              add     #1, AR1
  00010459  129CA4            cmpu    AR1 != AR2, TC1
  0001045C  21                || nop
  0001045D  046432            bcc     loc_10492, TC1  ; XREF OUT: 0x00010492:loc_10492
  00010460  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010466  A931004738        mov     *(#word_8E70), AR1  ; XREF OUT: 0x00008E70:word_8E70
  0001046B  4019              add     #1, AR1
  0001046D  C931004738        mov     AR1, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  00010472  3C3A              mov     #3, AR2
  00010474  129CA4            cmpu    AR1 != AR2, TC1
  00010477  21                || nop
  00010478  9674              xcc     !TC1
  0001047A  E63100004738      mov     #0, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  00010480  9674              xcc     !TC1
  00010482  E631060047A8      mov     #6, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010488  9664              xcc     TC1
  0001048A  E63166004736      mov     #66h, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  00010490  4A05              b       loc_10497  ; XREF OUT: 0x00010497:loc_10497
loc_10492:
  ; XREF IN: 0x0001045D(Code_Near_Jump)
  00010492  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
loc_10497:
  ; XREF IN: 0x00010490(Code_Near_Jump)
  00010497  C4310047A9        mov     T0, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  0001049C  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  000104A2  060608            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  000104A5  EC31BE004572      amar    *(#word_8AE4), XAR3  ; XREF OUT: 0x00008AE4:word_8AE4
  000104AB  A931004738        mov     *(#word_8E70), AR1  ; XREF OUT: 0x00008E70:word_8E70
  000104B0  90B0              mov     XAR3, AC0
  000104B2  7DFFFF19          and     #0FFFFh, AR1, AC1
  000104B6  2410              add     AC1, AC0
  000104B8  900A              mov     AC0, XAR2
  000104BA  7DFFFF19          and     #0FFFFh, AR1, AC1
  000104BE  90B0              mov     XAR3, AC0
  000104C0  AC4D002E          mov     *AR2(#2Eh), AR4
  000104C4  2410              add     AC1, AC0
  000104C6  900A              mov     AC0, XAR2
  000104C8  A94D002E          mov     *AR2(#2Eh), AR1
  000104CC  C931004736        mov     AR1, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  000104D1  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  000104D6  EC318E00479A      amar    *(#word_8F34), XAR0  ; XREF OUT: 0x00008F34:word_8F34
  000104DC  3495              neg     AR1, T1
  000104DE  7DFFFF0C          and     #0FFFFh, AR4, AC0
  000104E2  5C05              sfts    AC0, T1
  000104E4  180140            and     #1, AC0, T0
  000104E7  08FC24            call    sub_1010E  ; XREF OUT: 0x0001010E:sub_1010E
  000104EA  3C8A              mov     #8, AR2
  000104EC  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  000104F1  4019              add     #1, AR1
  000104F3  129CA4            cmpu    AR1 != AR2, TC1
  000104F6  21                || nop
  000104F7  04644F            bcc     loc_10549, TC1  ; XREF OUT: 0x00010549:loc_10549
  000104FA  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010500  DF3115004738      mov     uns(*(#word_8E70)), AC1  ; XREF OUT: 0x00008E70:word_8E70
  00010506  90B0              mov     XAR3, AC0
  00010508  2410              add     AC1, AC0
  0001050A  900B              mov     AC0, XAR3
  0001050C  E66D66002E        mov     #66h, *AR3(#2Eh)
  00010511  A931004738        mov     *(#word_8E70), AR1  ; XREF OUT: 0x00008E70:word_8E70
  00010516  4019              add     #1, AR1
  00010518  C931004738        mov     AR1, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  0001051D  3C3A              mov     #3, AR2
  0001051F  1290A4            cmpu    AR1 == AR2, TC1
  00010522  21                || nop
  00010523  64E4              bcc     loc_1052E, TC1  ; XREF OUT: 0x0001052E:loc_1052E
  00010525  3C6A              mov     #6, AR2
  00010527  129CA4            cmpu    AR1 != AR2, TC1
  0001052A  21                || nop
  0001052B  046420            bcc     loc_1054E, TC1  ; XREF OUT: 0x0001054E:loc_1054E
loc_1052E:
  ; XREF IN: 0x00010523(Code_Near_Jump)
  0001052E  A93100473A        mov     *(#word_8E74), AR1  ; XREF OUT: 0x00008E74:word_8E74
  00010533  9609              xcc     AR1 == #0
  00010535  E631000047AD      mov     #0, *(#word_8F5A)  ; XREF OUT: 0x00008F5A:word_8F5A
  0001053B  E63100004738      mov     #0, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  00010541  E631060047A8      mov     #6, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010547  4A05              b       loc_1054E  ; XREF OUT: 0x0001054E:loc_1054E
loc_10549:
  ; XREF IN: 0x000104F7(Code_Near_Jump)
  00010549  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
loc_1054E:
  ; XREF IN: 0x0001052B(Code_Near_Jump), 0x00010547(Code_Near_Jump)
  0001054E  C4310047A9        mov     T0, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  00010553  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  00010559  060551            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  0001055C  7A00000A          mov     #0 << #16, AC0
  00010560  DF3115004738      mov     uns(*(#word_8E70)), AC1  ; XREF OUT: 0x00008E70:word_8E70
  00010566  7E45A700          or      #45A7h, AC0, AC0
  0001056A  2410              add     AC1, AC0
  0001056C  900B              mov     AC0, XAR3
  0001056E  A961              mov     *AR3, AR1
  00010570  C931004736        mov     AR1, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  00010575  7DFFFF09          and     #0FFFFh, AR1, AC0
  00010579  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  0001057E  3495              neg     AR1, T1
  00010580  EC318E00479A      amar    *(#word_8F34), XAR0  ; XREF OUT: 0x00008F34:word_8F34
  00010586  5C05              sfts    AC0, T1
  00010588  180140            and     #1, AC0, T0
  0001058B  08FB80            call    sub_1010E  ; XREF OUT: 0x0001010E:sub_1010E
  0001058E  3C8A              mov     #8, AR2
  00010590  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  00010595  4019              add     #1, AR1
  00010597  129CA4            cmpu    AR1 != AR2, TC1
  0001059A  21                || nop
  0001059B  046431            bcc     loc_105CF, TC1  ; XREF OUT: 0x000105CF:loc_105CF
  0001059E  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  000105A4  A931004738        mov     *(#word_8E70), AR1  ; XREF OUT: 0x00008E70:word_8E70
  000105A9  4019              add     #1, AR1
  000105AB  C931004738        mov     AR1, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  000105B0  3C3A              mov     #3, AR2
  000105B2  1290A4            cmpu    AR1 == AR2, TC1
  000105B5  21                || nop
  000105B6  64E4              bcc     loc_105C1, TC1  ; XREF OUT: 0x000105C1:loc_105C1
  000105B8  3C6A              mov     #6, AR2
  000105BA  129CA4            cmpu    AR1 != AR2, TC1
  000105BD  21                || nop
  000105BE  046413            bcc     loc_105D4, TC1  ; XREF OUT: 0x000105D4:loc_105D4
loc_105C1:
  ; XREF IN: 0x000105B6(Code_Near_Jump)
  000105C1  E63100004738      mov     #0, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  000105C7  E631060047A8      mov     #6, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  000105CD  4A05              b       loc_105D4  ; XREF OUT: 0x000105D4:loc_105D4
loc_105CF:
  ; XREF IN: 0x0001059B(Code_Near_Jump)
  000105CF  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
loc_105D4:
  ; XREF IN: 0x000105BE(Code_Near_Jump), 0x000105CD(Code_Near_Jump)
  000105D4  C4310047A9        mov     T0, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  000105D9  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  000105DF  0604CB            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  000105E2  F03100010047AC    cmp     *(#word_8F58) == #1, TC1  ; XREF OUT: 0x00008F58:word_8F58
  000105E9  6D740290          bcc     loc_1087D, !TC1  ; XREF OUT: 0x0001087D:loc_1087D
  000105ED  EC31BE004572      amar    *(#word_8AE4), XAR3  ; XREF OUT: 0x00008AE4:word_8AE4
  000105F3  AC31004738        mov     *(#word_8E70), AR4  ; XREF OUT: 0x00008E70:word_8E70
  000105F8  90B0              mov     XAR3, AC0
  000105FA  7DFFFF1C          and     #0FFFFh, AR4, AC1
  000105FE  2410              add     AC1, AC0
  00010600  900A              mov     AC0, XAR2
  00010602  7DFFFF1C          and     #0FFFFh, AR4, AC1
  00010606  90B0              mov     XAR3, AC0
  00010608  A64D0029          mov     *AR2(#29h), T2
  0001060C  2410              add     AC1, AC0
  0001060E  900A              mov     AC0, XAR2
  00010610  A94D0029          mov     *AR2(#29h), AR1
  00010614  C931004736        mov     AR1, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  00010619  3C8A              mov     #8, AR2
  0001061B  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  00010620  1294A4            cmpu    AR1 < AR2, TC1
  00010623  21                || nop
  00010624  67E4              bcc     loc_10635, TC1  ; XREF OUT: 0x00010635:loc_10635
  00010626  3C85              mov     #8, T1
  00010628  2695              sub     AR1, T1
  0001062A  7DFFFF06          and     #0FFFFh, T2, AC0
  0001062E  5C05              sfts    AC0, T1
  00010630  180160            and     #1, AC0, T2
  00010633  4A0F              b       loc_10644  ; XREF OUT: 0x00010644:loc_10644
loc_10635:
  ; XREF IN: 0x00010624(Code_Near_Jump)
  00010635  76FFF858          mov     #-8, T1
  00010639  2695              sub     AR1, T1
  0001063B  7DFFFF06          and     #0FFFFh, T2, AC0
  0001063F  5C05              sfts    AC0, T1
  00010641  180160            and     #1, AC0, T2
loc_10644:
  ; XREF IN: 0x00010633(Code_Near_Jump)
  00010644  760010A8          mov     #10h, AR2
  00010648  4019              add     #1, AR1
  0001064A  1290A4            cmpu    AR1 == AR2, TC1
  0001064D  21                || nop
  0001064E  6D64021B          bcc     loc_1086D, TC1  ; XREF OUT: 0x0001086D:loc_1086D
  00010652  3C8A              mov     #8, AR2
  00010654  129CA4            cmpu    AR1 != AR2, TC1
  00010657  21                || nop
  00010658  6D64021A          bcc     loc_10876, TC1  ; XREF OUT: 0x00010876:loc_10876
  0001065C  3C4A              mov     #4, AR2
  0001065E  12CCA4            cmpu    AR4 != AR2, TC1
  00010661  21                || nop
  00010662  6D640200          bcc     loc_10866, TC1  ; XREF OUT: 0x00010866:loc_10866
  00010666  E631000047AC      mov     #0, *(#word_8F58)  ; XREF OUT: 0x00008F58:word_8F58
  0001066C  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010672  E63100004738      mov     #0, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  00010678  A931004739        mov     *(#word_8E72), AR1  ; XREF OUT: 0x00008E72:word_8E72
  0001067D  7B0001A9          add     #1, AR1, AR2
  00010681  CA31004739        mov     AR2, *(#word_8E72)  ; XREF OUT: 0x00008E72:word_8E72
  00010686  A93100479D        mov     *(#word_8F3A), AR1  ; XREF OUT: 0x00008F3A:word_8F3A
  0001068B  041927            bcc     loc_106B5, AR1 != #0  ; XREF OUT: 0x000106B5:loc_106B5
  0001068E  A9310047AD        mov     *(#word_8F5A), AR1  ; XREF OUT: 0x00008F5A:word_8F5A
  00010693  04191F            bcc     loc_106B5, AR1 != #0  ; XREF OUT: 0x000106B5:loc_106B5
  00010696  A93100473A        mov     *(#word_8E74), AR1  ; XREF OUT: 0x00008E74:word_8E74
  0001069B  040910            bcc     loc_106AE, AR1 == #0  ; XREF OUT: 0x000106AE:loc_106AE
  0001069E  3C9C              mov     #9, AR4
  000106A0  1290C4            cmpu    AR1 == AR4, TC1
  000106A3  21                || nop
  000106A4  6464              bcc     loc_106AE, TC1  ; XREF OUT: 0x000106AE:loc_106AE
  000106A6  3CAC              mov     #0Ah, AR4
  000106A8  129CC4            cmpu    AR1 != AR4, TC1
  000106AB  21                || nop
  000106AC  63E4              bcc     loc_106B5, TC1  ; XREF OUT: 0x000106B5:loc_106B5
loc_106AE:
  ; XREF IN: 0x0001069B(Code_Near_Jump), 0x000106A4(Code_Near_Jump)
  000106AE  F731FFFF00473B    add     #-1, *(#word_8E76)  ; XREF OUT: 0x00008E76:word_8E76
loc_106B5:
  ; XREF IN: 0x0001068B(Code_Near_Jump), 0x00010693(Code_Near_Jump), 0x000106AC(Code_Near_Jump)
  000106B5  A93100473B        mov     *(#word_8E76), AR1  ; XREF OUT: 0x00008E76:word_8E76
  000106BA  6D0901A0          bcc     loc_1085E, AR1 == #0  ; XREF OUT: 0x0001085E:loc_1085E
  000106BE  76001498          mov     #14h, AR1
  000106C2  1294A4            cmpu    AR1 < AR2, TC1
  000106C5  21                || nop
  000106C6  6D640186          bcc     loc_10850, TC1  ; XREF OUT: 0x00010850:loc_10850
  000106CA  FB3100FF00479A    mov     #0FFh, *(#word_8F34)  ; XREF OUT: 0x00008F34:word_8F34
  000106D1  3C8C              mov     #8, AR4
  000106D3  A93100473A        mov     *(#word_8E74), AR1  ; XREF OUT: 0x00008E74:word_8E74
  000106D8  12C490            cmp     AR4 < AR1, TC1
  000106DB  21                || nop
  000106DC  04641A            bcc     loc_106F9, TC1  ; XREF OUT: 0x000106F9:loc_106F9
  000106DF  3C8B              mov     #8, AR3
  000106E1  1290B0            cmp     AR1 == AR3, TC1
  000106E4  21                || nop
  000106E5  6D64013E          bcc     loc_10827, TC1  ; XREF OUT: 0x00010827:loc_10827
  000106E9  040960            bcc     loc_1074C, AR1 == #0  ; XREF OUT: 0x0001074C:loc_1074C
  000106EC  3C7A              mov     #7, AR2
  000106EE  1290A4            cmpu    AR1 == AR2, TC1
  000106F1  21                || nop
  000106F2  6D640146          bcc     loc_1083C, TC1  ; XREF OUT: 0x0001083C:loc_1083C
  000106F6  06018C            b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_106F9:
  ; XREF IN: 0x000106DC(Code_Near_Jump)
  000106F9  3C9A              mov     #9, AR2
  000106FB  1290A4            cmpu    AR1 == AR2, TC1
  000106FE  21                || nop
  000106FF  6D640115          bcc     loc_10818, TC1  ; XREF OUT: 0x00010818:loc_10818
  00010703  3CAA              mov     #0Ah, AR2
  00010705  1290A4            cmpu    AR1 == AR2, TC1
  00010708  21                || nop
  00010709  6D740178          bcc     loc_10885, !TC1  ; XREF OUT: 0x00010885:loc_10885
  0001070D  3C8A              mov     #8, AR2
  0001070F  A93100479C        mov     *(#word_8F38), AR1  ; XREF OUT: 0x00008F38:word_8F38
  00010714  1294A4            cmpu    AR1 < AR2, TC1
  00010717  21                || nop
  00010718  9674              xcc     !TC1
  0001071A  E63166004736      mov     #66h, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  00010720  04741A            bcc     loc_1073D, !TC1  ; XREF OUT: 0x0001073D:loc_1073D
  00010723  F831050000479C    mpymk   *(#word_8F38), #5, AC0  ; XREF OUT: 0x00008F38:word_8F38
  0001072A  4020              add     #2, AC0
  0001072C  7DFFFF10          and     #0FFFFh, AC0, AC1
  00010730  90B0              mov     XAR3, AC0
  00010732  2410              add     AC1, AC0
  00010734  900B              mov     AC0, XAR3
  00010736  A961              mov     *AR3, AR1
  00010738  C931004736        mov     AR1, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
loc_1073D:
  ; XREF IN: 0x00010720(Code_Near_Jump)
  0001073D  E6310A0047A8      mov     #0Ah, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010743  E6310000473A      mov     #0, *(#word_8E74)  ; XREF OUT: 0x00008E74:word_8E74
  00010749  060139            b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_1074C:
  ; XREF IN: 0x000106E9(Code_Near_Jump)
  0001074C  3C19              mov     #1, AR1
  0001074E  12AC94            cmpu    AR2 != AR1, TC1
  00010751  21                || nop
  00010752  046411            bcc     loc_10766, TC1  ; XREF OUT: 0x00010766:loc_10766
  00010755  760064B8          mov     #64h, AR3
  00010759  A9310045AD        mov     *(#word_8B5A), AR1  ; XREF OUT: 0x00008B5A:word_8B5A
  0001075E  1294B4            cmpu    AR1 < AR3, TC1
  00010761  21                || nop
  00010762  6D64008E          bcc     loc_107F4, TC1  ; XREF OUT: 0x000107F4:loc_107F4
loc_10766:
  ; XREF IN: 0x00010752(Code_Near_Jump)
  00010766  A93100473C        mov     *(#word_8E78), AR1  ; XREF OUT: 0x00008E78:word_8E78
  0001076B  041923            bcc     loc_10791, AR1 != #0  ; XREF OUT: 0x00010791:loc_10791
  0001076E  F03100010047AD    cmp     *(#word_8F5A) == #1, TC1  ; XREF OUT: 0x00008F5A:word_8F5A
  00010775  047419            bcc     loc_10791, !TC1  ; XREF OUT: 0x00010791:loc_10791
  00010778  A93100479C        mov     *(#word_8F38), AR1  ; XREF OUT: 0x00008F38:word_8F38
  0001077D  9609              xcc     AR1 == #0
  0001077F  E631080047A8      mov     #8, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010785  9609              xcc     AR1 == #0
  00010787  E6310800473A      mov     #8, *(#word_8E74)  ; XREF OUT: 0x00008E74:word_8E74
  0001078D  6D0900F4          bcc     loc_10885, AR1 == #0  ; XREF OUT: 0x00010885:loc_10885
loc_10791:
  ; XREF IN: 0x0001076B(Code_Near_Jump), 0x00010775(Code_Near_Jump)
  00010791  3C49              mov     #4, AR1
  00010793  1298A4            cmpu    AR1 >= AR2, TC1
  00010796  21                || nop
  00010797  046445            bcc     loc_107DF, TC1  ; XREF OUT: 0x000107DF:loc_107DF
  0001079A  A93100479C        mov     *(#word_8F38), AR1  ; XREF OUT: 0x00008F38:word_8F38
  0001079F  04092E            bcc     loc_107D0, AR1 == #0  ; XREF OUT: 0x000107D0:loc_107D0
  000107A2  3C9A              mov     #9, AR2
  000107A4  1298A4            cmpu    AR1 >= AR2, TC1
  000107A7  21                || nop
  000107A8  046425            bcc     loc_107D0, TC1  ; XREF OUT: 0x000107D0:loc_107D0
  000107AB  3C8A              mov     #8, AR2
  000107AD  1294A4            cmpu    AR1 < AR2, TC1
  000107B0  21                || nop
  000107B1  9674              xcc     !TC1
  000107B3  E63151004736      mov     #51h, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  000107B9  9664              xcc     TC1
  000107BB  E63155004736      mov     #55h, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  000107C1  E6310A0047A8      mov     #0Ah, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  000107C7  E6310A00473A      mov     #0Ah, *(#word_8E74)  ; XREF OUT: 0x00008E74:word_8E74
  000107CD  0600B5            b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_107D0:
  ; XREF IN: 0x0001079F(Code_Near_Jump), 0x000107A8(Code_Near_Jump)
  000107D0  E631090047A8      mov     #9, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  000107D6  E6310900473A      mov     #9, *(#word_8E74)  ; XREF OUT: 0x00008E74:word_8E74
  000107DC  0600A6            b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_107DF:
  ; XREF IN: 0x00010797(Code_Near_Jump)
  000107DF  E63155004736      mov     #55h, *(#word_8E6C)  ; XREF OUT: 0x00008E6C:word_8E6C
  000107E5  E6310A0047A8      mov     #0Ah, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  000107EB  E6310A00473A      mov     #0Ah, *(#word_8E74)  ; XREF OUT: 0x00008E74:word_8E74
  000107F1  060091            b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_107F4:
  ; XREF IN: 0x00010762(Code_Near_Jump)
  000107F4  EC318E004572      amar    *(#word_8AE4), XAR0  ; XREF OUT: 0x00008AE4:word_8AE4
  000107FA  FB0D00C20035      mov     #0C2h, *AR0(#35h)
  00010800  143684            aadd    #36h, AR0
  00010803  08F92D            call    sub_10133  ; XREF OUT: 0x00010133:sub_10133
  00010806  08F92A            call    sub_10133  ; XREF OUT: 0x00010133:sub_10133
  00010809  E631070047A8      mov     #7, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  0001080F  E6310700473A      mov     #7, *(#word_8E74)  ; XREF OUT: 0x00008E74:word_8E74
  00010815  06006D            b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_10818:
  ; XREF IN: 0x000106FF(Code_Near_Jump)
  00010818  E631090047A8      mov     #9, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  0001081E  E6310000473A      mov     #0, *(#word_8E74)  ; XREF OUT: 0x00008E74:word_8E74
  00010824  06005E            b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_10827:
  ; XREF IN: 0x000106E5(Code_Near_Jump)
  00010827  E63103004738      mov     #3, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  0001082D  E631080047A8      mov     #8, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010833  E6310000473A      mov     #0, *(#word_8E74)  ; XREF OUT: 0x00008E74:word_8E74
  00010839  060049            b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_1083C:
  ; XREF IN: 0x000106F2(Code_Near_Jump)
  0001083C  E63103004738      mov     #3, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  00010842  E631070047A8      mov     #7, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010848  E6310000473A      mov     #0, *(#word_8E74)  ; XREF OUT: 0x00008E74:word_8E74
  0001084E  4A35              b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_10850:
  ; XREF IN: 0x000106C6(Code_Near_Jump)
  00010850  E63100004739      mov     #0, *(#word_8E72)  ; XREF OUT: 0x00008E72:word_8E72
  00010856  E6310B0047A8      mov     #0Bh, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  0001085C  4A27              b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_1085E:
  ; XREF IN: 0x000106BA(Code_Near_Jump)
  0001085E  E6310C0047A8      mov     #0Ch, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010864  4A1F              b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_10866:
  ; XREF IN: 0x00010662(Code_Near_Jump)
  00010866  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  0001086B  4A18              b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_1086D:
  ; XREF IN: 0x0001064E(Code_Near_Jump)
  0001086D  401C              add     #1, AR4
  0001086F  CC31004738        mov     AR4, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  00010874  3C09              mov     #0, AR1
loc_10876:
  ; XREF IN: 0x00010658(Code_Near_Jump)
  00010876  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  0001087B  4A08              b       loc_10885  ; XREF OUT: 0x00010885:loc_10885
loc_1087D:
  ; XREF IN: 0x000105E9(Code_Near_Jump)
  0001087D  E631010047AA      mov     #1, *(#word_8F54)  ; XREF OUT: 0x00008F54:word_8F54
  00010883  3C06              mov     #0, T2
loc_10885:
  ; XREF IN: 0x000106F6(Code_Near_Jump), 0x00010709(Code_Near_Jump), 0x00010749(Code_Near_Jump), 0x0001078D(Code_Near_Jump), 0x000107CD(Code_Near_Jump), 0x000107DC(Code_Near_Jump), 0x000107F1(Code_Near_Jump), 0x00010815(Code_Near_Jump), ... (+7)
  00010885  C6310047A9        mov     T2, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  0001088A  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  00010890  06021A            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  00010893  EC318E004745      amar    *(#word_8E8A), XAR0  ; XREF OUT: 0x00008E8A:word_8E8A
  00010899  DF3105004738      mov     uns(*(#word_8E70)), AC0  ; XREF OUT: 0x00008E70:word_8E70
  0001089F  9081              mov     XAR0, AC1
  000108A1  DF3125004737      mov     uns(*(#word_8E6E)), AC2  ; XREF OUT: 0x00008E6E:word_8E6E
  000108A7  7A00000A          mov     #0 << #16, AC0
  000108AB  2501              || add AC0, AC1
  000108AD  7E52C100          or      #52C1h, AC0, AC0
  000108B1  2420              add     AC2, AC0
  000108B3  900B              mov     AC0, XAR3
  000108B5  A961              mov     *AR3, AR1
  000108B7  901B              mov     AC1, XAR3
  000108B9  3C04              mov     #0, T0
  000108BB  8D6189            and     *AR3, AR1, AR1
  000108BE  1C9954            || aadd #54h, AR0
  000108C1  3C14              mov     #1, T0
  000108C3  9E99              xccpart AR1 != #0
  000108C5  08F846            call    sub_1010E  ; XREF OUT: 0x0001010E:sub_1010E
  000108C8  A931004738        mov     *(#word_8E70), AR1  ; XREF OUT: 0x00008E70:word_8E70
  000108CD  4039              add     #3, AR1
  000108CF  C931004738        mov     AR1, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  000108D4  760052A8          mov     #52h, AR2
  000108D8  1290A4            cmpu    AR1 == AR2, TC1
  000108DB  21                || nop
  000108DC  04645C            bcc     loc_1093B, TC1  ; XREF OUT: 0x0001093B:loc_1093B
  000108DF  760053A8          mov     #53h, AR2
  000108E3  129CA4            cmpu    AR1 != AR2, TC1
  000108E6  21                || nop
  000108E7  04647B            bcc     loc_10965, TC1  ; XREF OUT: 0x00010965:loc_10965
  000108EA  E63102004738      mov     #2, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  000108F0  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  000108F5  3C8A              mov     #8, AR2
  000108F7  4019              add     #1, AR1
  000108F9  129CA4            cmpu    AR1 != AR2, TC1
  000108FC  21                || nop
  000108FD  046434            bcc     loc_10934, TC1  ; XREF OUT: 0x00010934:loc_10934
  00010900  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010906  E63100004738      mov     #0, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  0001090C  A93100479E        mov     *(#word_8F3C), AR1  ; XREF OUT: 0x00008F3C:word_8F3C
  00010911  9609              xcc     AR1 == #0
  00010913  E63114004739      mov     #14h, *(#word_8E72)  ; XREF OUT: 0x00008E72:word_8E72
  00010919  9609              xcc     AR1 == #0
  0001091B  E631060047A8      mov     #6, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010921  9619              xcc     AR1 != #0
  00010923  FB3100FF00479A    mov     #0FFh, *(#word_8F34)  ; XREF OUT: 0x00008F34:word_8F34
  0001092A  9619              xcc     AR1 != #0
  0001092C  E6310F0047A8      mov     #0Fh, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010932  4A31              b       loc_10965  ; XREF OUT: 0x00010965:loc_10965
loc_10934:
  ; XREF IN: 0x000108FD(Code_Near_Jump)
  00010934  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010939  4A2A              b       loc_10965  ; XREF OUT: 0x00010965:loc_10965
loc_1093B:
  ; XREF IN: 0x000108DC(Code_Near_Jump)
  0001093B  E63101004738      mov     #1, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  00010941  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  00010946  3C8A              mov     #8, AR2
  00010948  4019              add     #1, AR1
  0001094A  1290A4            cmpu    AR1 == AR2, TC1
  0001094D  21                || nop
  0001094E  9674              xcc     !TC1
  00010950  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010955  9664              xcc     TC1
  00010957  E63102004738      mov     #2, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  0001095D  9664              xcc     TC1
  0001095F  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
loc_10965:
  ; XREF IN: 0x000108E7(Code_Near_Jump), 0x00010932(Code_Near_Jump), 0x00010939(Code_Near_Jump)
  00010965  C4310047A9        mov     T0, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  0001096A  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  00010970  06013A            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  00010973  EC318E004745      amar    *(#word_8E8A), XAR0  ; XREF OUT: 0x00008E8A:word_8E8A
  00010979  DF3105004738      mov     uns(*(#word_8E70)), AC0  ; XREF OUT: 0x00008E70:word_8E70
  0001097F  9081              mov     XAR0, AC1
  00010981  DF3125004737      mov     uns(*(#word_8E6E)), AC2  ; XREF OUT: 0x00008E6E:word_8E6E
  00010987  7A00000A          mov     #0 << #16, AC0
  0001098B  2501              || add AC0, AC1
  0001098D  7E52C100          or      #52C1h, AC0, AC0
  00010991  2420              add     AC2, AC0
  00010993  900B              mov     AC0, XAR3
  00010995  A961              mov     *AR3, AR1
  00010997  901B              mov     AC1, XAR3
  00010999  3C04              mov     #0, T0
  0001099B  8D6189            and     *AR3, AR1, AR1
  0001099E  1C9954            || aadd #54h, AR0
  000109A1  3C14              mov     #1, T0
  000109A3  9E99              xccpart AR1 != #0
  000109A5  08F766            call    sub_1010E  ; XREF OUT: 0x0001010E:sub_1010E
  000109A8  A931004738        mov     *(#word_8E70), AR1  ; XREF OUT: 0x00008E70:word_8E70
  000109AD  4039              add     #3, AR1
  000109AF  C931004738        mov     AR1, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  000109B4  760054A8          mov     #54h, AR2
  000109B8  1290A4            cmpu    AR1 == AR2, TC1
  000109BB  21                || nop
  000109BC  046435            bcc     loc_109F4, TC1  ; XREF OUT: 0x000109F4:loc_109F4
  000109BF  760055A8          mov     #55h, AR2
  000109C3  129CA4            cmpu    AR1 != AR2, TC1
  000109C6  21                || nop
  000109C7  046454            bcc     loc_10A1E, TC1  ; XREF OUT: 0x00010A1E:loc_10A1E
  000109CA  E63101004738      mov     #1, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  000109D0  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  000109D5  4019              add     #1, AR1
  000109D7  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  000109DC  3C4A              mov     #4, AR2
  000109DE  129CA4            cmpu    AR1 != AR2, TC1
  000109E1  21                || nop
  000109E2  9674              xcc     !TC1
  000109E4  E63101004738      mov     #1, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  000109EA  9674              xcc     !TC1
  000109EC  E631050047A8      mov     #5, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  000109F2  4A2A              b       loc_10A1E  ; XREF OUT: 0x00010A1E:loc_10A1E
loc_109F4:
  ; XREF IN: 0x000109BC(Code_Near_Jump)
  000109F4  E63100004738      mov     #0, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  000109FA  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  000109FF  3C8A              mov     #8, AR2
  00010A01  4019              add     #1, AR1
  00010A03  1290A4            cmpu    AR1 == AR2, TC1
  00010A06  21                || nop
  00010A07  9674              xcc     !TC1
  00010A09  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010A0E  9664              xcc     TC1
  00010A10  E63101004738      mov     #1, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  00010A16  9664              xcc     TC1
  00010A18  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
loc_10A1E:
  ; XREF IN: 0x000109C7(Code_Near_Jump), 0x000109F2(Code_Near_Jump)
  00010A1E  C4310047A9        mov     T0, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  00010A23  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  00010A29  060081            b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  00010A2C  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  00010A31  3C00              mov     #0, AC0
  00010A33  7C000F59          sub     #0Fh, AR1, T1
  00010A37  7EECA000          or      #0ECA0h, AC0, AC0
  00010A3B  5C05              sfts    AC0, T1
  00010A3D  1801B0            and     #1, AC0, AR3
  00010A40  3CFA              mov     #0Fh, AR2
  00010A42  4019              add     #1, AR1
  00010A44  1290A4            cmpu    AR1 == AR2, TC1
  00010A47  21                || nop
  00010A48  9674              xcc     !TC1
  00010A4A  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010A4F  047419            bcc     loc_10A6B, !TC1  ; XREF OUT: 0x00010A6B:loc_10A6B
  00010A52  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010A58  E63100004738      mov     #0, *(#word_8E70)  ; XREF OUT: 0x00008E70:word_8E70
  00010A5E  FB3100FF004799    mov     #0FFh, *(#word_8F32)  ; XREF OUT: 0x00008F32:word_8F32
  00010A65  E631040047A8      mov     #4, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
loc_10A6B:
  ; XREF IN: 0x00010A4F(Code_Near_Jump)
  00010A6B  CB310047A9        mov     AR3, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  00010A70  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
  00010A76  4A35              b       loc_10AAD  ; XREF OUT: 0x00010AAD:loc_10AAD
  00010A78  A931004737        mov     *(#word_8E6E), AR1  ; XREF OUT: 0x00008E6E:word_8E6E
  00010A7D  4019              add     #1, AR1
  00010A7F  1801B9            and     #1, AR1, AR3
  00010A82  AA310047AE        mov     *(#word_8F5C), AR2  ; XREF OUT: 0x00008F5C:word_8F5C
  00010A87  1290A4            cmpu    AR1 == AR2, TC1
  00010A8A  21                || nop
  00010A8B  9674              xcc     !TC1
  00010A8D  C931004737        mov     AR1, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010A92  9664              xcc     TC1
  00010A94  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010A9A  9664              xcc     TC1
  00010A9C  E631030047A8      mov     #3, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
  00010AA2  CB310047A9        mov     AR3, *(#word_8F52)  ; XREF OUT: 0x00008F52:word_8F52
  00010AA7  EC31BE0047A8      amar    *(#word_8F50), XAR3  ; XREF OUT: 0x00008F50:word_8F50
loc_10AAD:
  ; XREF IN: 0x000101BF(Code_Near_Jump), 0x0001026A(Code_Near_Jump), 0x0001029B(Code_Near_Jump), 0x000102DA(Code_Near_Jump), 0x00010311(Code_Near_Jump), 0x00010361(Code_Near_Jump), 0x0001042E(Code_Near_Jump), 0x000104A2(Code_Near_Jump), ... (+6)
  00010AAD  90D0              mov     XAR5, AC0
  00010AAF  6280              bcc     loc_10AB6, AC0 == #0  ; XREF OUT: 0x00010AB6:loc_10AB6
  00010AB1  4C05              rpt     #5
  00010AB3  806694            mov     *AR3+, *AR5+
loc_10AB6:
  ; XREF IN: 0x00010AAF(Code_Near_Jump)
  00010AB6  4E01              aadd    #1, SP
  00010AB8  50D4              popboth XAR5
  00010ABA  5062              pop     T2
  00010ABC  4804              ret
