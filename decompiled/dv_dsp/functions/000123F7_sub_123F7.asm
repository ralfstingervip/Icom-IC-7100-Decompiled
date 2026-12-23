; ============================================================================
; Function: sub_123F7
; Address:  0x000123F7 - 0x00012460 (size=105 bytes, chunks=1)
; Callers (1):
;   <- 0x00014D91 (sub_14CF8) [Code_Near_Call]
; ============================================================================

sub_123F7:
  ; XREF IN: 0x00014D91(Code_Near_Call)
  000123F7  AA31018B60        mov     *(#word_316C0), AR2  ; XREF OUT: 0x000316C0:word_316C0
  000123FC  A931018B62        mov     *(#word_316C4), AR1  ; XREF OUT: 0x000316C4:word_316C4
  00012401  760019B8          mov     #19h, AR3
  00012405  12A4B4            cmpu    AR2 < AR3, TC1
  00012408  21                || nop
  00012409  3C0A              mov     #0, AR2
  0001240B  9EF4              xccpart !TC1
  0001240D  760050B8          mov     #50h, AR3
  00012411  1294B4            cmpu    AR1 < AR3, TC1
  00012414  21                || nop
  00012415  3C09              mov     #0, AR1
  00012417  9EF4              xccpart !TC1
  00012419  7DFFFF0A          and     #0FFFFh, AR2, AC0
  0001241D  104504            sfts    AC0, #4, AC1
  00012420  104306            add     AC0 << #6, AC1
  00012423  7DFFFF09          and     #0FFFFh, AR1, AC0
  00012427  7A00010A          mov     #1 << #16, AC0
  0001242B  2501              || add AC0, AC1
  0001242D  7E838E00          or      #838Eh, AC0, AC0
  00012431  2410              add     AC1, AC0
  00012433  900B              mov     AC0, XAR3
  00012435  A461              mov     *AR3, T0
  00012437  760050B8          mov     #50h, AR3
  0001243B  4019              add     #1, AR1
  0001243D  1294B4            cmpu    AR1 < AR3, TC1
  00012440  21                || nop
  00012441  046415            bcc     loc_12459, TC1  ; XREF OUT: 0x00012459:loc_12459
  00012444  76001998          mov     #19h, AR1
  00012448  401A              add     #1, AR2
  0001244A  12A494            cmpu    AR2 < AR1, TC1
  0001244D  21                || nop
  0001244E  3C0A              mov     #0, AR2
  00012450  9EF4              xccpart !TC1
  00012452  CA31018B60        mov     AR2, *(#word_316C0)  ; XREF OUT: 0x000316C0:word_316C0
  00012457  3C09              mov     #0, AR1
loc_12459:
  ; XREF IN: 0x00012441(Code_Near_Jump)
  00012459  C931018B62        mov     AR1, *(#word_316C4)  ; XREF OUT: 0x000316C4:word_316C4
  0001245E  4804              ret
