; ============================================================================
; Function: sub_14201
; Address:  0x00014201 - 0x000142CA (size=201 bytes, chunks=1)
; Callers (1):
;   <- 0x000159CF (sub_157E1) [Code_Near_Call]
; Callees (4):
;   -> 0x0001665C (sub_1665C) [Code_Near_Call]
;   -> 0x00016DB0 (sub_16DB0) [Code_Near_Call]
;   -> 0x0001411E (sub_1411E) [Code_Near_Call]
;   -> 0x000165FE (sub_165FE) [Code_Near_Call]
; ============================================================================

sub_14201:
  ; XREF IN: 0x000159CF(Code_Near_Call)
  00014201  5066              psh     T2
  00014203  5076              psh     T3
  00014205  50D5              pshboth XAR5
  00014207  50E5              pshboth XAR6
  00014209  50F5              pshboth XAR7
  0001420B  20                nop
  0001420C  20                nop
  0001420D  4EB8              aadd    #-48h, SP
  0001420F  EC01FE            amar    *AR0, XAR7
  00014212  90F0              mov     XAR7, AC0
  00014214  6D0000A4          bcc     loc_142BC, AC0 == #0  ; XREF OUT: 0x000142BC:loc_142BC
  00014218  A931002D00        mov     *(#word_5A00), AR1  ; XREF OUT: 0x00005A00:word_5A00
  0001421D  040951            bcc     loc_14271, AR1 == #0  ; XREF OUT: 0x00014271:loc_14271
  00014220  A931002CFF        mov     *(#word_59FE), AR1  ; XREF OUT: 0x000059FE:word_59FE
  00014225  041942            bcc     loc_1426A, AR1 != #0  ; XREF OUT: 0x0001426A:loc_1426A
  00014228  EC31EE00531D      amar    *(#word_A63A), XAR6  ; XREF OUT: 0x0000A63A:word_A63A
  0001422E  EC31DE001924      amar    *(#word_3248), XAR5  ; XREF OUT: 0x00003248:word_3248
  00014234  76004878          mov     #48h, T3
  00014238  3C06              mov     #0, T2
loc_1423A:
  ; XREF IN: 0x00014265(Code_Near_Jump)
  0001423A  ECC18E            amar    *AR6, XAR0
  0001423D  2364              || mov T2, T0
  0001423F  6C01665C          call    sub_1665C  ; XREF OUT: 0x0001665C:sub_1665C
  00014243  DF3105002CFE      mov     uns(*(#word_59FC)), AC0  ; XREF OUT: 0x000059FC:word_59FC
  00014249  104504            sfts    AC0, #4, AC1
  0001424C  104305            add     AC0 << #5, AC1
  0001424F  7DFFFF06          and     #0FFFFh, T2, AC0
  00014253  2401              add     AC0, AC1
  00014255  90D0              mov     XAR5, AC0
  00014257  2410              add     AC1, AC0
  00014259  900B              mov     AC0, XAR3
  0001425B  C46D12E9          mov     T0, *AR3(#12E9h)
  0001425F  4016              add     #1, T2
  00014261  126474            cmpu    T2 < T3, TC1
  00014264  21                || nop
  00014265  0464D2            bcc     loc_1423A, TC1  ; XREF OUT: 0x0001423A:loc_1423A
  00014268  4A07              b       loc_14271  ; XREF OUT: 0x00014271:loc_14271
loc_1426A:
  ; XREF IN: 0x00014225(Code_Near_Jump)
  0001426A  F731FFFF002CFF    add     #-1, *(#word_59FE)  ; XREF OUT: 0x000059FE:word_59FE
loc_14271:
  ; XREF IN: 0x0001421D(Code_Near_Jump), 0x00014268(Code_Near_Jump)
  00014271  DF3105002CFE      mov     uns(*(#word_59FC)), AC0  ; XREF OUT: 0x000059FC:word_59FC
  00014277  EC31AE001924      amar    *(#word_3248), XAR2  ; XREF OUT: 0x00003248:word_3248
  0001427D  104504            sfts    AC0, #4, AC1
  00014280  104305            add     AC0 << #5, AC1
  00014283  90A0              mov     XAR2, AC0
  00014285  2410              add     AC1, AC0
  00014287  900B              mov     AC0, XAR3
  00014289  9048              mov     XSP, XAR0
  0001428B  3C04              mov     #0, T0
  0001428D  B44F0BE2          amar    *+AR2(#0BE2h)
  00014291  B46F12E9          amar    *+AR3(#12E9h)
  00014295  90B0              mov     XAR3, AC0
  00014297  9009              mov     AC0, XAR1
  00014299  6C016DB0          call    sub_16DB0  ; XREF OUT: 0x00016DB0:sub_16DB0
  0001429D  08FE7E            call    sub_1411E  ; XREF OUT: 0x0001411E:sub_1411E
  000142A0  904D              mov     XSP, XAR5
  000142A2  3C06              mov     #0, T2
  000142A4  76004878          mov     #48h, T3
loc_142A8:
  ; XREF IN: 0x000142B9(Code_Near_Jump)
  000142A8  A5A3              mov     *AR5+, T1
  000142AA  ECE18E            amar    *AR7, XAR0
  000142AD  2364              || mov T2, T0
  000142AF  6C0165FE          call    sub_165FE  ; XREF OUT: 0x000165FE:sub_165FE
  000142B3  4016              add     #1, T2
  000142B5  126474            cmpu    T2 < T3, TC1
  000142B8  21                || nop
  000142B9  0464EC            bcc     loc_142A8, TC1  ; XREF OUT: 0x000142A8:loc_142A8
loc_142BC:
  ; XREF IN: 0x00014214(Code_Near_Jump)
  000142BC  4E48              aadd    #48h, SP
  000142BE  50F4              popboth XAR7
  000142C0  50E4              popboth XAR6
  000142C2  50D4              popboth XAR5
  000142C4  5072              pop     T3
  000142C6  5062              pop     T2
  000142C8  4804              ret
