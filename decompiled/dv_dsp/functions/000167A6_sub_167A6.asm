; ============================================================================
; Function: sub_167A6
; Address:  0x000167A6 - 0x00016807 (size=97 bytes, chunks=1)
; Callers (1):
;   <- 0x00015686 (sub_15091) [Code_Near_Call]
; ============================================================================

sub_167A6:
  ; XREF IN: 0x00015686(Code_Near_Call)
  000167A6  2282              mov     AR0, AC2
  000167A8  EC31BE015B1C      amar    *(#word_2B638), XAR3  ; XREF OUT: 0x0002B638:word_2B638
  000167AE  DF311501671C      mov     uns(*(#word_2CE38)), AC1  ; XREF OUT: 0x0002CE38:word_2CE38
  000167B4  90B0              mov     XAR3, AC0
  000167B6  2410              add     AC1, AC0
  000167B8  900A              mov     AC0, XAR2
  000167BA  C441              mov     T0, *AR2
  000167BC  DF311501671C      mov     uns(*(#word_2CE38)), AC1  ; XREF OUT: 0x0002CE38:word_2CE38
  000167C2  90B0              mov     XAR3, AC0
  000167C4  2410              add     AC1, AC0
  000167C6  900A              mov     AC0, XAR2
  000167C8  C54D0400          mov     T1, *AR2(#400h)
  000167CC  AA3101671C        mov     *(#word_2CE38), AR2  ; XREF OUT: 0x0002CE38:word_2CE38
  000167D1  90B0              mov     XAR3, AC0
  000167D3  7DFFFF1A          and     #0FFFFh, AR2, AC1
  000167D7  2410              add     AC1, AC0
  000167D9  900B              mov     AC0, XAR3
  000167DB  7B0001CA          add     #1, AR2, AR4
  000167DF  CC3101671C        mov     AR4, *(#word_2CE38)  ; XREF OUT: 0x0002CE38:word_2CE38
  000167E4  106708            sftl    AC2, #8, AC1
  000167E7  19FF99            || and #0FFh, AR1, AR1
  000167EA  2419              add     AC1, AR1
  000167EC  C96D0800          mov     AR1, *AR3(#800h)
  000167F0  760400A8          mov     #400h, AR2
  000167F4  A93101671C        mov     *(#word_2CE38), AR1  ; XREF OUT: 0x0002CE38:word_2CE38
  000167F9  1294A4            cmpu    AR1 < AR2, TC1
  000167FC  21                || nop
  000167FD  9674              xcc     !TC1
  000167FF  E6310001671C      mov     #0, *(#word_2CE38)  ; XREF OUT: 0x0002CE38:word_2CE38
  00016805  4804              ret
