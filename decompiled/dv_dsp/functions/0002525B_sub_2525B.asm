; ============================================================================
; Function: sub_2525B
; Address:  0x0002525B - 0x000252F0 (size=149 bytes, chunks=1)
; Callers (1):
;   <- 0x00025519 (sub_253D6) [Code_Near_Call]
; Callees (1):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_2525B:
  ; XREF IN: 0x00025519(Code_Near_Call)
  0002525B  76333498          mov     #3334h, AR1
  0002525F  3976              || psh T3, T2
  00025261  224D              mov     T0, AR5
  00025263  51D5              || pshboth XAR5
  00025265  12D490            cmp     AR5 < AR1, TC1
  00025268  763333D8          mov     #3333h, AR5
  0002526C  9EF4              xccpart !TC1
  0002526E  52D0              mov     AR5, hi(AC0)
  00025270  51F5              || pshboth XAR7
  00025272  4EFF              aadd    #-1, SP
  00025274  1A0010            or      #0, AC0, AC1
  00025277  3C14              mov     #1, T0
  00025279  EC01FE            amar    *AR0, XAR7
  0002527C  111820            || exp AC1, T2
  0002527F  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00025282  3F48              || mov #-4, AR0
  00025284  2668              sub     T2, AR0
  00025286  5D09              || sfts AC0, T2
  00025288  7A40000A          mov     #4000h << #16, AC0
  0002528C  4505              || mov hi(AC0), T1
  0002528E  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00025292  A6FD              mov     *(AR7+T0B), T2
  00025294  1268D0            cmp     T2 >= AR5, TC1
  00025297  046448            bcc     loc_252E2, TC1  ; XREF OUT: 0x000252E2:loc_252E2
  0002529A  ECE1BE            amar    *AR7, XAR3
  0002529D  A000              mov     IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0002529F  4763              || bset FRCT
  000252A1  1408B4            aadd    #8, AR3
  000252A4  118501            || sfts AC0, #1, AC2
loc_252A7:
  ; XREF IN: 0x000252DF(Code_Near_Jump)
  000252A7  5240              mov     T0, hi(AC0)
  000252A9  4792              || bclr SATD
  000252AB  5808              mpy     T2, AC0
  000252AD  1A0010            or      #0, AC0, AC1
  000252B0  101810            exp     AC1, T1
  000252B3  5C05              sfts    AC0, T1
  000252B5  2250              mov     T1, AC0
  000252B7  4507              || mov hi(AC0), T3
  000252B9  4450              sfts    AC0, #1
  000252BB  2325              || mov AC2, T1
  000252BD  2605              sub     AC0, T1
  000252BF  4285              sub     #8, T1
  000252C1  5370              || mov T3, hi(AC0)
  000252C3  580C              mpy     T3, AC0
  000252C5  5C05              sfts    AC0, T1
  000252C7  100500            sfts    AC0, #0
  000252CA  D36100            mpym    *AR3, AC0
  000252CD  BC63              mov     hi(AC0), *AR3+
  000252CF  4793              || bset SATD
  000252D1  20                nop
  000252D2  20                nop
  000252D3  20                nop
  000252D4  B1FD              mov     *(AR7+T0B) << #16, AC1
  000252D6  5360              || mov T2, hi(AC0)
  000252D8  2410              add     AC1, AC0
  000252DA  4406              mov     hi(AC0), T2
  000252DC  1264D0            cmp     T2 < AR5, TC1
  000252DF  0464C5            bcc     loc_252A7, TC1  ; XREF OUT: 0x000252A7:loc_252A7
loc_252E2:
  ; XREF IN: 0x00025297(Code_Near_Jump)
  000252E2  4E01              aadd    #1, SP
  000252E4  50F4              popboth XAR7
  000252E6  50D4              popboth XAR5
  000252E8  3A76              pop     T3, T2
  000252EA  4662              bclr    FRCT
  000252EC  4692              bclr    SATD
  000252EE  4804              ret
