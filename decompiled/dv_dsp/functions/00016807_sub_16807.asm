; ============================================================================
; Function: sub_16807
; Address:  0x00016807 - 0x0001689E (size=151 bytes, chunks=1)
; Callers (1):
;   <- 0x000160AA (isr_PROG1_I2S0_RX) [Code_Near_Call]
; ============================================================================

sub_16807:
  ; XREF IN: 0x000160AA(Code_Near_Call)
  00016807  A931004A2F        mov     *(#word_945E), AR1  ; XREF OUT: 0x0000945E:word_945E
  0001680C  6D09008C          bcc     locret_1689C, AR1 == #0  ; XREF OUT: 0x0001689C:locret_1689C
  00016810  A93101671E        mov     *(#word_2CE3C), AR1  ; XREF OUT: 0x0002CE3C:word_2CE3C
  00016815  041918            bcc     loc_16830, AR1 != #0  ; XREF OUT: 0x00016830:loc_16830
  00016818  760100A8          mov     #100h, AR2
  0001681C  A93101671C        mov     *(#word_2CE38), AR1  ; XREF OUT: 0x0002CE38:word_2CE38
  00016821  12A894            cmpu    AR2 >= AR1, TC1
  00016824  21                || nop
  00016825  9674              xcc     !TC1
  00016827  E6310101671E      mov     #1, *(#word_2CE3C)  ; XREF OUT: 0x0002CE3C:word_2CE3C
  0001682D  06006C            b       locret_1689C  ; XREF OUT: 0x0001689C:locret_1689C
loc_16830:
  ; XREF IN: 0x00016815(Code_Near_Jump)
  00016830  7A00010A          mov     #1 << #16, AC0
  00016834  DF311501671D      mov     uns(*(#word_2CE3A)), AC1  ; XREF OUT: 0x0002CE3A:word_2CE3A
  0001683A  7E631C00          or      #631Ch, AC0, AC0
  0001683E  2410              add     AC1, AC0
  00016840  900B              mov     AC0, XAR3
  00016842  A061              mov     *AR3, AC0
  00016844  1801B0            and     #1, AC0, AR3
  00016847  3C5A              mov     #5, AR2
  00016849  76FF0090          bfxtr   #0FF00h, AC0, AR1
  0001684D  12A894            cmpu    AR2 >= AR1, TC1
  00016850  21                || nop
  00016851  9674              xcc     !TC1
  00016853  A9511C0A          mov     port(#1C0Ah), AR1
  00016857  EC1C90            bset    @0Eh, AR1
  0001685A  9674              xcc     !TC1
  0001685C  C9511C0A          mov     AR1, port(#1C0Ah)
  00016860  9664              xcc     TC1
  00016862  A9511C0A          mov     port(#1C0Ah), AR1
  00016866  EC1C92            bclr    @0Eh, AR1
  00016869  9664              xcc     TC1
  0001686B  C9511C0A          mov     AR1, port(#1C0Ah)
  0001686F  18011B            and     #1, AR3, AC1
  00016872  A0511C0A          mov     port(#1C0Ah), AC0
  00016876  EC1A02            bclr    @0Dh, AC0
  00016879  10110D            or      AC1 << #13, AC0
  0001687C  C0511C0A          mov     AC0, port(#1C0Ah)
  00016880  F731000101671D    add     #1, *(#word_2CE3A)  ; XREF OUT: 0x0002CE3A:word_2CE3A
  00016887  760400A8          mov     #400h, AR2
  0001688B  A93101671D        mov     *(#word_2CE3A), AR1  ; XREF OUT: 0x0002CE3A:word_2CE3A
  00016890  1294A4            cmpu    AR1 < AR2, TC1
  00016893  21                || nop
  00016894  9674              xcc     !TC1
  00016896  E6310001671D      mov     #0, *(#word_2CE3A)  ; XREF OUT: 0x0002CE3A:word_2CE3A
locret_1689C:
  ; XREF IN: 0x0001680C(Code_Near_Jump), 0x0001682D(Code_Near_Jump)
  0001689C  4804              ret
