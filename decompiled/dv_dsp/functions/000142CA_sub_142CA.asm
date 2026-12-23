; ============================================================================
; Function: sub_142CA
; Address:  0x000142CA - 0x000142E0 (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0x00015989 (sub_157E1) [Code_Near_Call]
;   <- 0x000159A6 (sub_157E1) [Code_Near_Call]
; ============================================================================

sub_142CA:
  ; XREF IN: 0x00015989(Code_Near_Call), 0x000159A6(Code_Near_Call)
  000142CA  A931002CFE        mov     *(#word_59FC), AR1  ; XREF OUT: 0x000059FC:word_59FC
  000142CF  AA31002CFD        mov     *(#word_59FA), AR2  ; XREF OUT: 0x000059FA:word_59FA
  000142D4  12AC94            cmpu    AR2 != AR1, TC1
  000142D7  21                || nop
  000142D8  3C04              mov     #0, T0
  000142DA  3C14              mov     #1, T0
  000142DC  9EE4              xccpart TC1
  000142DE  4804              ret
