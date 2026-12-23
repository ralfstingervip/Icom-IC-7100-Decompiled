; ============================================================================
; Function: sub_1000D
; Address:  0x0001000D - 0x00010046 (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0x000100DB (sub_10046) [Code_Near_Call]
; ============================================================================

sub_1000D:
  ; XREF IN: 0x000100DB(Code_Near_Call)
  0001000D  A93100472E        mov     *(#word_8E5C), AR1  ; XREF OUT: 0x00008E5C:word_8E5C
  00010012  180FA9            and     #0Fh, AR1, AR2
  00010015  3C99              mov     #9, AR1
  00010017  1294A4            cmpu    AR1 < AR2, TC1
  0001001A  21                || nop
  0001001B  04641B            bcc     loc_10039, TC1  ; XREF OUT: 0x00010039:loc_10039
  0001001E  A03100472E        mov     *(#word_8E5C), AC0  ; XREF OUT: 0x00008E5C:word_8E5C
  00010023  76FFF090          bfxtr   #0FFF0h, AC0, AR1
  00010027  76005AB8          mov     #5Ah, AR3
  0001002B  5390              || mov AR1, hi(AC0)
  0001002D  1E0A00            mpyk    #0Ah, AC0
  00010030  18FF90            and     #0FFh, AC0, AR1
  00010033  12B894            cmpu    AR3 >= AR1, TC1
  00010036  21                || nop
  00010037  6364              bcc     loc_1003F, TC1  ; XREF OUT: 0x0001003F:loc_1003F
loc_10039:
  ; XREF IN: 0x0001001B(Code_Near_Jump)
  00010039  7600FF48          mov     #0FFh, T0
  0001003D  4A05              b       locret_10044  ; XREF OUT: 0x00010044:locret_10044
loc_1003F:
  ; XREF IN: 0x00010037(Code_Near_Jump)
  0001003F  24A9              add     AR2, AR1
  00010041  18FF49            and     #0FFh, AR1, T0
locret_10044:
  ; XREF IN: 0x0001003D(Code_Near_Jump)
  00010044  4804              ret
