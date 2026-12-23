; ============================================================================
; Function: sub_16499
; Address:  0x00016499 - 0x000164AF (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0x00012EC2 (sub_12EBC) [Code_Near_Call]
;   <- 0x00016975 (sub_1695C) [Code_Near_Call]
; ============================================================================

sub_16499:
  ; XREF IN: 0x00012EC2(Code_Near_Call), 0x00016975(Code_Near_Call)
  00016499  A931002DFE        mov     *(#word_5BFC), AR1  ; XREF OUT: 0x00005BFC:word_5BFC
  0001649E  AA31002DFD        mov     *(#word_5BFA), AR2  ; XREF OUT: 0x00005BFA:word_5BFA
  000164A3  3C04              mov     #0, T0
  000164A5  12A094            cmpu    AR2 == AR1, TC1
  000164A8  21                || nop
  000164A9  3C14              mov     #1, T0
  000164AB  9EF4              xccpart !TC1
  000164AD  4804              ret
