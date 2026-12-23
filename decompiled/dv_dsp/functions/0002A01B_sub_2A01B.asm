; ============================================================================
; Function: sub_2A01B
; Address:  0x0002A01B - 0x0002A0A7 (size=140 bytes, chunks=1)
; Callers (1):
;   <- 0x00025253 (sub_251BC) [Code_Near_Call]
; ============================================================================

sub_2A01B:
  ; XREF IN: 0x00025253(Code_Near_Call)
  0002A01B  5066              psh     T2
  0002A01D  4EF0              aadd    #-10h, SP
  0002A01F  904B              mov     XSP, XAR3
  0002A021  B46F0000          amar    *+AR3(#0)
  0002A025  3CE9              mov     #0Eh, AR1
  0002A027  160079            mov     #7, BRC0
  0002A02A  4A8B              rptblocal loc_2A037  ; XREF OUT: 0x0002A037:loc_2A037
  0002A02C  3496              neg     AR1, T2
  0002A02E  5C49              sfts    AC0, T2, AC1
  0002A030  1803A1            and     #3, AC1, AR2
  0002A033  CA73              mov     AR2, *AR3(short(#1))
  0002A035  4329              || sub #2, AR1
loc_2A037:
  ; XREF IN: 0x0002A02A(Data_Informational)
  0002A037  8C61BA1402        mov     AR2, *AR3
  0002A03C  5240              mov     T0, hi(AC0)
  0002A03E  4763              || bset FRCT
  0002A040  1E2000            mpyk    #20h, AC0
  0002A043  10853C            sfts    AC0, #-4, AC2
  0002A046  1A0002            or      #0, AC2, AC0
  0002A049  043539            bcc     loc_2A085, T1 <= #0  ; XREF OUT: 0x0002A085:loc_2A085
  0002A04C  3CF6              mov     #0Fh, T2
  0002A04E  7C000195          sub     #1, T1, AR1
  0002A052  529E              mov     AR1, BRC0
  0002A054  4404              mov     hi(AC0), T0
  0002A056  3064              min     T2, T0
  0002A058  EC01AE            amar    *AR0, XAR2
  0002A05B  904B              mov     XSP, XAR3
  0002A05D  B46F0000          amar    *+AR3(#0)
  0002A061  4AA0              rptblocal loc_2A083  ; XREF OUT: 0x0002A083:loc_2A083
  0002A063  807D04            mov     *AR3(T0), *AR2
  0002A066  4114              || add #1, T0
  0002A068  3064              min     T2, T0
  0002A06A  A96B              mov     *AR3(T0), AR1
  0002A06C  DA4199            or      *AR2, AR1, AR1
  0002A06F  3C39              mov     #3, AR1
  0002A071  239C              || mov AR1, AR4
  0002A073  12C490            cmp     AR4 < AR1, TC1
  0002A076  2520              || add AC2, AC0
  0002A078  CC41              mov     AR4, *AR2
  0002A07A  4504              || mov hi(AC0), T0
  0002A07C  3064              min     T2, T0
  0002A07E  E64101            mov     #1, *AR2
  0002A081  9E74              || xcc !TC1
loc_2A083:
  ; XREF IN: 0x0002A061(Data_Informational)
  0002A083  B443              amar    *AR2+
loc_2A085:
  ; XREF IN: 0x0002A049(Code_Near_Jump)
  0002A085  76003898          mov     #38h, AR1
  0002A089  125890            cmp     T1 >= AR1, TC1
  0002A08C  046410            bcc     loc_2A09F, TC1  ; XREF OUT: 0x0002A09F:loc_2A09F
  0002A08F  76003798          mov     #37h, AR1
  0002A093  2659              sub     T1, AR1
  0002A095  529C              mov     AR1, CSR
  0002A097  145080            aadd    T1, AR0
  0002A09A  4900              || rpt CSR
  0002A09C  E60300            mov     #0, *AR0+
loc_2A09F:
  ; XREF IN: 0x0002A08C(Code_Near_Jump)
  0002A09F  4662              bclr    FRCT
  0002A0A1  4E10              aadd    #10h, SP
  0002A0A3  5062              pop     T2
  0002A0A5  4804              ret
