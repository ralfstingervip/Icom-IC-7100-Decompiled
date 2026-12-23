; ============================================================================
; Function: sub_1473C
; Address:  0x0001473C - 0x0001480D (size=209 bytes, chunks=1)
; Callers (1):
;   <- 0x0001636E (sub_16355) [Code_Near_Call]
; Callees (3):
;   -> 0x000129BC (sub_129BC) [Code_Near_Call]
;   -> 0x00012A04 (sub_12A04) [Code_Near_Call]
;   -> 0x00012A38 (sub_12A38) [Code_Near_Call]
; ============================================================================

sub_1473C:
  ; XREF IN: 0x0001636E(Code_Near_Call)
  0001473C  5066              psh     T2
  0001473E  5076              psh     T3
  00014740  50D5              pshboth XAR5
  00014742  4EFA              aadd    #-6, SP
  00014744  A931001900        mov     *(#word_3200), AR1  ; XREF OUT: 0x00003200:word_3200
  00014749  AB31001901        mov     *(#word_3202), AR3  ; XREF OUT: 0x00003202:word_3202
  0001474E  12B494            cmpu    AR3 < AR1, TC1
  00014751  21                || nop
  00014752  046413            bcc     loc_14768, TC1  ; XREF OUT: 0x00014768:loc_14768
  00014755  1298B4            cmpu    AR1 >= AR3, TC1
  00014758  21                || nop
  00014759  6D6400A6          bcc     loc_14803, TC1  ; XREF OUT: 0x00014803:loc_14803
  0001475D  26B9              sub     AR3, AR1
  0001475F  7B0400A9          add     #400h, AR1, AR2
  00014763  679A              bcc     loc_14774, AR2 != #0  ; XREF OUT: 0x00014774:loc_14774
  00014765  06009B            b       loc_14803  ; XREF OUT: 0x00014803:loc_14803
loc_14768:
  ; XREF IN: 0x00014752(Code_Near_Jump)
  00014768  229A              mov     AR1, AR2
  0001476A  26BA              sub     AR3, AR2
  0001476C  1290B4            cmpu    AR1 == AR3, TC1
  0001476F  21                || nop
  00014770  6D64008F          bcc     loc_14803, TC1  ; XREF OUT: 0x00014803:loc_14803
loc_14774:
  ; XREF IN: 0x00014763(Code_Near_Jump)
  00014774  7603D098          mov     #3D0h, AR1
  00014778  12A894            cmpu    AR2 >= AR1, TC1
  0001477B  21                || nop
  0001477C  6D640083          bcc     loc_14803, TC1  ; XREF OUT: 0x00014803:loc_14803
  00014780  A931001906        mov     *(#word_320C), AR1  ; XREF OUT: 0x0000320C:word_320C
  00014785  041915            bcc     loc_1479D, AR1 != #0  ; XREF OUT: 0x0001479D:loc_1479D
  00014788  6C0129BC          call    sub_129BC  ; XREF OUT: 0x000129BC:sub_129BC
  0001478C  9604              xcc     T0 == #0
  0001478E  E63100001906      mov     #0, *(#word_320C)  ; XREF OUT: 0x0000320C:word_320C
  00014794  04046C            bcc     loc_14803, T0 == #0  ; XREF OUT: 0x00014803:loc_14803
  00014797  E63101001906      mov     #1, *(#word_320C)  ; XREF OUT: 0x0000320C:word_320C
loc_1479D:
  ; XREF IN: 0x00014785(Code_Near_Jump)
  0001479D  6C012A04          call    sub_12A04  ; XREF OUT: 0x00012A04:sub_12A04
  000147A1  9048              mov     XSP, XAR0
  000147A3  6C012A38          call    sub_12A38  ; XREF OUT: 0x00012A38:sub_12A38
  000147A7  76039C68          mov     #39Ch, T2
  000147AB  76040078          mov     #400h, T3
  000147AF  160059            mov     #5, BRC0
  000147B2  A431001915        mov     *(#word_322A), T0  ; XREF OUT: 0x0000322A:word_322A
  000147B7  A531001907        mov     *(#word_320E), T1  ; XREF OUT: 0x0000320E:word_320E
  000147BC  A931001900        mov     *(#word_3200), AR1  ; XREF OUT: 0x00003200:word_3200
  000147C1  EC31BE000100      amar    *(#word_200), XAR3  ; XREF OUT: 0x00000200:word_200
  000147C7  904A              mov     XSP, XAR2
  000147C9  4BAB              || rptblocal loc_147F6  ; XREF OUT: 0x000147F6:loc_147F6
  000147CB  7DFFFF19          and     #0FFFFh, AR1, AC1
  000147CF  90B0              mov     XAR3, AC0
  000147D1  2410              add     AC1, AC0
  000147D3  900C              mov     AC0, XAR4
  000147D5  D641D4            add     *AR2, T0, AR5
  000147D8  4019              add     #1, AR1
  000147DA  CD81              mov     AR5, *AR4
  000147DC  139474            || cmpu AR1 < T3, TC1
  000147DF  3C09              mov     #0, AR1
  000147E1  9EF4              xccpart !TC1
  000147E3  041510            bcc     loc_147F6, T1 != #0  ; XREF OUT: 0x000147F6:loc_147F6
  000147E6  126894            cmpu    T2 >= AR1, TC1
  000147E9  21                || nop
  000147EA  3C15              mov     #1, T1
  000147EC  9EF4              xccpart !TC1
  000147EE  9674              xcc     !TC1
  000147F0  E63101001907      mov     #1, *(#word_320E)  ; XREF OUT: 0x0000320E:word_320E
loc_147F6:
  ; XREF IN: 0x000147E3(Code_Near_Jump), 0x000147C9(Data_Informational)
  000147F6  B443              amar    *AR2+
  000147F8  C931001900        mov     AR1, *(#word_3200)  ; XREF OUT: 0x00003200:word_3200
  000147FD  E63100001906      mov     #0, *(#word_320C)  ; XREF OUT: 0x0000320C:word_320C
loc_14803:
  ; XREF IN: 0x00014759(Code_Near_Jump), 0x00014765(Code_Near_Jump), 0x00014770(Code_Near_Jump), 0x0001477C(Code_Near_Jump), 0x00014794(Code_Near_Jump)
  00014803  4E06              aadd    #6, SP
  00014805  50D4              popboth XAR5
  00014807  5072              pop     T3
  00014809  5062              pop     T2
  0001480B  4804              ret
