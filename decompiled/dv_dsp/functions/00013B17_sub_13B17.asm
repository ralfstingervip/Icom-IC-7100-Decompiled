; ============================================================================
; Function: sub_13B17
; Address:  0x00013B17 - 0x00013B60 (size=73 bytes, chunks=1)
; Callers (2):
;   <- 0x00012195 (sub_1215D) [Code_Near_Call]
;   <- 0x0001223D (sub_1219D) [Code_Near_Call]
; ============================================================================

sub_13B17:
  ; XREF IN: 0x00012195(Code_Near_Call), 0x0001223D(Code_Near_Call)
  00013B17  3C8A              mov     #8, AR2
  00013B19  A931004537        mov     *(#word_8A6E), AR1  ; XREF OUT: 0x00008A6E:word_8A6E
  00013B1E  1294A4            cmpu    AR1 < AR2, TC1
  00013B21  21                || nop
  00013B22  3C09              mov     #0, AR1
  00013B24  9EF4              xccpart !TC1
  00013B26  5290              mov     AR1, hi(AC0)
  00013B28  100700            sftl    AC0, #0
  00013B2B  7900A110          mpyk    #0A1h, AC0, AC1
  00013B2F  7A00000A          mov     #0 << #16, AC0
  00013B33  7E3F0200          or      #3F02h, AC0, AC0
  00013B37  2410              add     AC1, AC0
  00013B39  900B              mov     AC0, XAR3
  00013B3B  C46D012D          mov     T0, *AR3(#12Dh)
  00013B3F  B46F012E          amar    *+AR3(#12Eh)
  00013B43  4C9F              rpt     #9Fh
  00013B45  800594            mov     *AR0+, *AR3+
  00013B48  4019              add     #1, AR1
  00013B4A  1294A4            cmpu    AR1 < AR2, TC1
  00013B4D  21                || nop
  00013B4E  3C09              mov     #0, AR1
  00013B50  9EF4              xccpart !TC1
  00013B52  C931004537        mov     AR1, *(#word_8A6E)  ; XREF OUT: 0x00008A6E:word_8A6E
  00013B57  F5310040004570    or      #40h, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013B5E  4804              ret
