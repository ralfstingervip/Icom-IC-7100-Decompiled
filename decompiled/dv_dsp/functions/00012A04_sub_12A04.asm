; ============================================================================
; Function: sub_12A04
; Address:  0x00012A04 - 0x00012A38 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0x0001479D (sub_1473C) [Code_Near_Call]
; ============================================================================

sub_12A04:
  ; XREF IN: 0x0001479D(Code_Near_Call)
  00012A04  760140A8          mov     #140h, AR2
  00012A08  A931018CA8        mov     *(#word_31950), AR1  ; XREF OUT: 0x00031950:word_31950
  00012A0D  1294A4            cmpu    AR1 < AR2, TC1
  00012A10  21                || nop
  00012A11  3C09              mov     #0, AR1
  00012A13  9EF4              xccpart !TC1
  00012A15  7A00010A          mov     #1 << #16, AC0
  00012A19  7E8B6700          or      #8B67h, AC0, AC0
  00012A1D  7DFFFF19          and     #0FFFFh, AR1, AC1
  00012A21  2410              add     AC1, AC0
  00012A23  900B              mov     AC0, XAR3
  00012A25  A461              mov     *AR3, T0
  00012A27  4019              add     #1, AR1
  00012A29  1294A4            cmpu    AR1 < AR2, TC1
  00012A2C  21                || nop
  00012A2D  3C09              mov     #0, AR1
  00012A2F  9EF4              xccpart !TC1
  00012A31  C931018CA8        mov     AR1, *(#word_31950)  ; XREF OUT: 0x00031950:word_31950
  00012A36  4804              ret
