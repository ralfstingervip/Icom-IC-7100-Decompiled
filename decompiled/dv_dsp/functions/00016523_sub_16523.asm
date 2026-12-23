; ============================================================================
; Function: sub_16523
; Address:  0x00016523 - 0x00016539 (size=22 bytes, chunks=1)
; Callers (3):
;   <- 0x00013851 (sub_1384F) [Code_Near_Call]
;   <- 0x000138A0 (sub_1384F) [Code_Near_Call]
;   <- 0x0001696E (sub_1695C) [Code_Near_Call]
; ============================================================================

sub_16523:
  ; XREF IN: 0x00013851(Code_Near_Call), 0x000138A0(Code_Near_Call), 0x0001696E(Code_Near_Call)
  00016523  A931002DFC        mov     *(#word_5BF8), AR1  ; XREF OUT: 0x00005BF8:word_5BF8
  00016528  AA31002DFB        mov     *(#word_5BF6), AR2  ; XREF OUT: 0x00005BF6:word_5BF6
  0001652D  3C04              mov     #0, T0
  0001652F  12A094            cmpu    AR2 == AR1, TC1
  00016532  21                || nop
  00016533  3C14              mov     #1, T0
  00016535  9EF4              xccpart !TC1
  00016537  4804              ret
