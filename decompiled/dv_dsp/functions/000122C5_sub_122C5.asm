; ============================================================================
; Function: sub_122C5
; Address:  0x000122C5 - 0x0001238E (size=201 bytes, chunks=1)
; Callers (1):
;   <- 0x000137A2 (sub_133B3) [Code_Near_Call]
; Callees (1):
;   -> 0x00011F4C (sub_11F4C) [Code_Near_Call]
; ============================================================================

sub_122C5:
  ; XREF IN: 0x000137A2(Code_Near_Call)
  000122C5  5066              psh     T2
  000122C7  5076              psh     T3
  000122C9  50D5              pshboth XAR5
  000122CB  20                nop
  000122CC  50E5              pshboth XAR6
  000122CE  50F5              pshboth XAR7
  000122D0  EC01DE            amar    *AR0, XAR5
  000122D3  76001998          mov     #19h, AR1
  000122D7  A631018B5F        mov     *(#word_316BE), T2  ; XREF OUT: 0x000316BE:word_316BE
  000122DC  126494            cmpu    T2 < AR1, TC1
  000122DF  21                || nop
  000122E0  3C06              mov     #0, T2
  000122E2  9EF4              xccpart !TC1
  000122E4  7DFFFF06          and     #0FFFFh, T2, AC0
  000122E8  104504            sfts    AC0, #4, AC1
  000122EB  AE31004A0D        mov     *(#word_941A), AR6  ; XREF OUT: 0x0000941A:word_941A
  000122F0  104306            add     AC0 << #6, AC1
  000122F3  7A00010A          mov     #1 << #16, AC0
  000122F7  7E838E00          or      #838Eh, AC0, AC0
  000122FB  76005078          mov     #50h, T3
  000122FF  2510              || add AC1, AC0
  00012301  900F              mov     AC0, XAR7
loc_12303:
  ; XREF IN: 0x00012316(Code_Near_Jump)
  00012303  DFA343            mov     uns(low_byte(*AR5+)), T0
  00012306  A0A3              mov     *AR5+, AC0
  00012308  100708            sftl    AC0, #8
  0001230B  2A04              or      AC0, T0
  0001230D  22E5              mov     AR6, T1
  0001230F  08FC3A            call    sub_11F4C  ; XREF OUT: 0x00011F4C:sub_11F4C
  00012312  C4E3              mov     T0, *AR7+
  00012314  4217              sub     #1, T3
  00012316  0417EA            bcc     loc_12303, T3 != #0  ; XREF OUT: 0x00012303:loc_12303
  00012319  76001998          mov     #19h, AR1
  0001231D  4016              add     #1, T2
  0001231F  126494            cmpu    T2 < AR1, TC1
  00012322  21                || nop
  00012323  3C06              mov     #0, T2
  00012325  9EF4              xccpart !TC1
  00012327  AA31018B60        mov     *(#word_316C0), AR2  ; XREF OUT: 0x000316C0:word_316C0
  0001232C  12A464            cmpu    AR2 < T2, TC1
  0001232F  21                || nop
  00012330  046419            bcc     loc_1234C, TC1  ; XREF OUT: 0x0001234C:loc_1234C
  00012333  1268A4            cmpu    T2 >= AR2, TC1
  00012336  21                || nop
  00012337  046443            bcc     loc_1237D, TC1  ; XREF OUT: 0x0001237D:loc_1237D
  0001233A  2269              mov     T2, AR1
  0001233C  3CFA              mov     #0Fh, AR2
  0001233E  27A9              || sub AR2, AR1
  00012340  7B001999          add     #19h, AR1
  00012344  12A894            cmpu    AR2 >= AR1, TC1
  00012347  21                || nop
  00012348  67E4              bcc     loc_12359, TC1  ; XREF OUT: 0x00012359:loc_12359
  0001234A  4A1D              b       loc_12369  ; XREF OUT: 0x00012369:loc_12369
loc_1234C:
  ; XREF IN: 0x00012330(Code_Near_Jump)
  0001234C  2269              mov     T2, AR1
  0001234E  3CFA              mov     #0Fh, AR2
  00012350  27A9              || sub AR2, AR1
  00012352  12A494            cmpu    AR2 < AR1, TC1
  00012355  21                || nop
  00012356  046410            bcc     loc_12369, TC1  ; XREF OUT: 0x00012369:loc_12369
loc_12359:
  ; XREF IN: 0x00012348(Code_Near_Jump)
  00012359  3CAA              mov     #0Ah, AR2
  0001235B  1294A4            cmpu    AR1 < AR2, TC1
  0001235E  21                || nop
  0001235F  9674              xcc     !TC1
  00012361  E63101018B5E      mov     #1, *(#word_316BC)  ; XREF OUT: 0x000316BC:word_316BC
  00012367  4A14              b       loc_1237D  ; XREF OUT: 0x0001237D:loc_1237D
loc_12369:
  ; XREF IN: 0x0001234A(Code_Near_Jump), 0x00012356(Code_Near_Jump)
  00012369  46B3              bset    INTM
  0001236B  20                nop
  0001236C  20                nop
  0001236D  20                nop
  0001236E  20                nop
  0001236F  20                nop
  00012370  A9511C0A          mov     port(#1C0Ah), AR1
  00012374  EC1892            bclr    @0Ch, AR1
  00012377  C9511C0A          mov     AR1, port(#1C0Ah)
  0001237B  46B2              bclr    INTM
loc_1237D:
  ; XREF IN: 0x00012337(Code_Near_Jump), 0x00012367(Code_Near_Jump)
  0001237D  C631018B5F        mov     T2, *(#word_316BE)  ; XREF OUT: 0x000316BE:word_316BE
  00012382  50F4              popboth XAR7
  00012384  50E4              popboth XAR6
  00012386  50D4              popboth XAR5
  00012388  5072              pop     T3
  0001238A  5062              pop     T2
  0001238C  4804              ret
