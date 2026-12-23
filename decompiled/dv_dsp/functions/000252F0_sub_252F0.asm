; ============================================================================
; Function: sub_252F0
; Address:  0x000252F0 - 0x000253D6 (size=230 bytes, chunks=1)
; Callers (1):
;   <- 0x0002551F (sub_253D6) [Code_Near_Call]
; ============================================================================

sub_252F0:
  ; XREF IN: 0x0002551F(Code_Near_Call)
  000252F0  3876              psh     T3, T2
  000252F2  4E8F              aadd    #-71h, SP
  000252F4  A915              mov     *(AR0-T1), AR1
  000252F6  04391B            bcc     loc_25314, AR1 <= #0  ; XREF OUT: 0x00025314:loc_25314
  000252F9  4219              sub     #1, AR1
  000252FB  529E              mov     AR1, BRC0
  000252FD  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00025300  EC01BE            amar    *AR0, XAR3
  00025303  EC70CE            amar    TRN1, XAR4  ; XREF OUT: 0x00000070:MMR_TRN1
  00025306  A50D0042          mov     *AR0(#42h), T1
  0002530A  1408B4            aadd    #8, AR3
  0002530D  4B82              || rptblocal loc_25311  ; XREF OUT: 0x00025311:loc_25311
  0002530F  C583              mov     T1, *AR4+
loc_25311:
  ; XREF IN: 0x0002530D(Data_Informational)
  00025311  806514            mov     *AR3+, *AR2+
loc_25314:
  ; XREF IN: 0x000252F6(Code_Near_Jump)
  00025314  AC1D              mov     *(AR0+T0B), AR4
  00025316  A515              mov     *(AR0-T1), T1
  00025318  52C0              mov     AR4, hi(AC0)
  0002531A  4763              || bset FRCT
  0002531C  5804              mpy     T1, AC0
  0002531E  10050C            sfts    AC0, #12
  00025321  D31D05            mpym    *(AR0+T0B), T1, AC0
  00025324  4509              || mov hi(AC0), AR1
  00025326  10050C            sfts    AC0, #12
  00025329  764CCEB8          mov     #4CCEh, AR3
  0002532D  450A              || mov hi(AC0), AR2
  0002532F  12A4B0            cmp     AR2 < AR3, TC1
  00025332  046453            bcc     loc_25388, TC1  ; XREF OUT: 0x00025388:loc_25388
  00025335  7C000165          sub     #1, T1, T2
  00025339  EC70BE            amar    TRN1, XAR3  ; XREF OUT: 0x00000070:MMR_TRN1
  0002533C  53C0              || mov AR4, hi(AC0)
  0002533E  A40D0042          mov     *AR0(#42h), T0
  00025342  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00025345  11853D            || sfts AC0, #-3, AC2
  00025348  1460B0            aadd    T2, AR3
  0002534B  1560A8            || aadd T2, AR2
loc_2534E:
  ; XREF IN: 0x00025385(Code_Near_Jump)
  0002534E  5290              mov     AR1, hi(AC0)
  00025350  4762              || bclr FRCT
  00025352  796AAB00          mpyk    #6AABh, AC0
  00025356  100531            sfts    AC0, #-15
  00025359  2206              mov     AC0, T2
  0002535B  4663              bset    FRCT
  0002535D  D34106            mpym    *AR2, T2, AC0
  00025360  100830            exp     AC0, T3
  00025363  D34106            mpym    *AR2, T2, AC0
  00025366  1A0010            or      #0, AC0, AC1
  00025369  234C              || mov T0, AR4
  0002536B  101820            exp     AC1, T2
  0002536E  267C              sub     T3, AR4
  00025370  401C              add     #1, AR4
  00025372  5D09              || sfts AC0, T2
  00025374  BC45              mov     hi(AC0), *AR2-
  00025376  5390              || mov AR1, hi(AC0)
  00025378  CC65              mov     AR4, *AR3-
  0002537A  2720              || sub AC2, AC0
  0002537C  764CCEC8          mov     #4CCEh, AR4
  00025380  4509              || mov hi(AC0), AR1
  00025382  1298C0            cmp     AR1 >= AR4, TC1
  00025385  0464C6            bcc     loc_2534E, TC1  ; XREF OUT: 0x0002534E:loc_2534E
loc_25388:
  ; XREF IN: 0x00025332(Code_Near_Jump)
  00025388  3C29              mov     #2, AR1
  0002538A  125490            cmp     T1 < AR1, TC1
  0002538D  A670              mov     TRN1, T2  ; XREF OUT: 0x00000070:MMR_TRN1
  0002538F  046414            bcc     loc_253A6, TC1  ; XREF OUT: 0x000253A6:loc_253A6
  00025392  7C000295          sub     #2, T1, AR1
  00025396  529E              mov     AR1, BRC0
  00025398  EC72BE            amar    BRC1, XAR3  ; XREF OUT: 0x00000072:MMR_BRC1
  0002539B  4B85              || rptblocal loc_253A2  ; XREF OUT: 0x000253A2:loc_253A2
  0002539D  A963              mov     *AR3+, AR1
  0002539F  126890            cmp     T2 >= AR1, TC1
loc_253A2:
  ; XREF IN: 0x0002539B(Data_Informational)
  000253A2  2296              mov     AR1, T2
  000253A4  9EF4              xccpart !TC1
loc_253A6:
  ; XREF IN: 0x0002538F(Code_Near_Jump)
  000253A6  043521            bcc     loc_253CA, T1 <= #0  ; XREF OUT: 0x000253CA:loc_253CA
  000253A9  EC01BE            amar    *AR0, XAR3
  000253AC  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  000253AF  1408B4            aadd    #8, AR3
  000253B2  3D09              || mov #0, AR1
  000253B4  EC70CE            amar    TRN1, XAR4  ; XREF OUT: 0x00000070:MMR_TRN1
loc_253B7:
  ; XREF IN: 0x000253C7(Code_Near_Jump)
  000253B7  D88356            sub     T2, *AR4+, T1
  000253BA  B043              mov     *AR2+ << #16, AC0
  000253BC  5C05              sfts    AC0, T1
  000253BE  BC63              mov     hi(AC0), *AR3+
  000253C0  A515              mov     *(AR0-T1), T1
  000253C2  4119              || add #1, AR1
  000253C4  129450            cmp     AR1 < T1, TC1
  000253C7  0464ED            bcc     loc_253B7, TC1  ; XREF OUT: 0x000253B7:loc_253B7
loc_253CA:
  ; XREF IN: 0x000253A6(Code_Near_Jump)
  000253CA  C60D0042          mov     T2, *AR0(#42h)
  000253CE  4E71              aadd    #71h, SP
  000253D0  3A76              pop     T3, T2
  000253D2  4662              bclr    FRCT
  000253D4  4804              ret
