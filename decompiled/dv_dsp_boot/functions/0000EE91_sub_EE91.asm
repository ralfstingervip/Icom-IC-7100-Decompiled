; ============================================================================
; Function: sub_EE91
; Address:  0x0000EE91 - 0x0000EEA7 (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0x0000ECCD (sub_ECCB) [Code_Near_Call]
;   <- 0x0000ED1C (sub_ECCB) [Code_Near_Call]
; ============================================================================

sub_EE91:
  ; XREF IN: 0x0000ECCD(Code_Near_Call), 0x0000ED1C(Code_Near_Call)
  0000EE91  A931002801        mov     *(#word_5002), AR1  ; XREF OUT: 0x00005002:word_5002
  0000EE96  AA31002800        mov     *(#word_5000), AR2  ; XREF OUT: 0x00005000:word_5000
  0000EE9B  3C04              mov     #0, T0
  0000EE9D  12A094            cmpu    AR2 == AR1, TC1
  0000EEA0  21                || nop
  0000EEA1  3C14              mov     #1, T0
  0000EEA3  9EF4              xccpart !TC1
  0000EEA5  4804              ret
