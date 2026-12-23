; ============================================================================
; Function: sub_12482
; Address:  0x00012482 - 0x000124DB (size=89 bytes, chunks=1)
; Callers (1):
;   <- 0x00014D97 (sub_14CF8) [Code_Near_Call]
; ============================================================================

sub_12482:
  ; XREF IN: 0x00014D97(Code_Near_Call)
  00012482  A931018B5E        mov     *(#word_316BC), AR1  ; XREF OUT: 0x000316BC:word_316BC
  00012487  04094F            bcc     locret_124D9, AR1 == #0  ; XREF OUT: 0x000124D9:locret_124D9
  0001248A  A931018B5F        mov     *(#word_316BE), AR1  ; XREF OUT: 0x000316BE:word_316BE
  0001248F  AA31018B60        mov     *(#word_316C0), AR2  ; XREF OUT: 0x000316C0:word_316C0
  00012494  12A494            cmpu    AR2 < AR1, TC1
  00012497  21                || nop
  00012498  046417            bcc     loc_124B2, TC1  ; XREF OUT: 0x000124B2:loc_124B2
  0001249B  1298A4            cmpu    AR1 >= AR2, TC1
  0001249E  21                || nop
  0001249F  04641D            bcc     loc_124BF, TC1  ; XREF OUT: 0x000124BF:loc_124BF
  000124A2  3CAA              mov     #0Ah, AR2
  000124A4  27A9              || sub AR2, AR1
  000124A6  7B001999          add     #19h, AR1
  000124AA  1294A4            cmpu    AR1 < AR2, TC1
  000124AD  21                || nop
  000124AE  66E4              bcc     loc_124BD, TC1  ; XREF OUT: 0x000124BD:loc_124BD
  000124B0  4A27              b       locret_124D9  ; XREF OUT: 0x000124D9:locret_124D9
loc_124B2:
  ; XREF IN: 0x00012498(Code_Near_Jump)
  000124B2  26A9              sub     AR2, AR1
  000124B4  3CAA              mov     #0Ah, AR2
  000124B6  1298A4            cmpu    AR1 >= AR2, TC1
  000124B9  21                || nop
  000124BA  04641C            bcc     locret_124D9, TC1  ; XREF OUT: 0x000124D9:locret_124D9
loc_124BD:
  ; XREF IN: 0x000124AE(Code_Near_Jump)
  000124BD  6319              bcc     loc_124C5, AR1 != #0  ; XREF OUT: 0x000124C5:loc_124C5
loc_124BF:
  ; XREF IN: 0x0001249F(Code_Near_Jump)
  000124BF  E63100018B5E      mov     #0, *(#word_316BC)  ; XREF OUT: 0x000316BC:word_316BC
loc_124C5:
  ; XREF IN: 0x000124BD(Code_Near_Jump)
  000124C5  46B3              bset    INTM
  000124C7  20                nop
  000124C8  20                nop
  000124C9  20                nop
  000124CA  20                nop
  000124CB  20                nop
  000124CC  A9511C0A          mov     port(#1C0Ah), AR1
  000124D0  EC1890            bset    @0Ch, AR1
  000124D3  C9511C0A          mov     AR1, port(#1C0Ah)
  000124D7  46B2              bclr    INTM
locret_124D9:
  ; XREF IN: 0x00012487(Code_Near_Jump), 0x000124B0(Code_Near_Jump), 0x000124BA(Code_Near_Jump)
  000124D9  4804              ret
