; ============================================================================
; Function: sub_12646
; Address:  0x00012646 - 0x000126B5 (size=111 bytes, chunks=1)
; Callers (1):
;   <- 0x000156FD (sub_156C5) [Code_Near_Call]
; ============================================================================

sub_12646:
  ; XREF IN: 0x000156FD(Code_Near_Call)
  00012646  A931018B64        mov     *(#word_316C8), AR1  ; XREF OUT: 0x000316C8:word_316C8
  0001264B  040951            bcc     loc_1269F, AR1 == #0  ; XREF OUT: 0x0001269F:loc_1269F
  0001264E  A931018B65        mov     *(#word_316CA), AR1  ; XREF OUT: 0x000316CA:word_316CA
  00012653  AA31018B66        mov     *(#word_316CC), AR2  ; XREF OUT: 0x000316CC:word_316CC
  00012658  12A494            cmpu    AR2 < AR1, TC1
  0001265B  21                || nop
  0001265C  046417            bcc     loc_12676, TC1  ; XREF OUT: 0x00012676:loc_12676
  0001265F  1298A4            cmpu    AR1 >= AR2, TC1
  00012662  21                || nop
  00012663  04641D            bcc     loc_12683, TC1  ; XREF OUT: 0x00012683:loc_12683
  00012666  3C2A              mov     #2, AR2
  00012668  27A9              || sub AR2, AR1
  0001266A  7B00D499          add     #0D4h, AR1
  0001266E  12A894            cmpu    AR2 >= AR1, TC1
  00012671  21                || nop
  00012672  66E4              bcc     loc_12681, TC1  ; XREF OUT: 0x00012681:loc_12681
  00012674  4A3D              b       locret_126B3  ; XREF OUT: 0x000126B3:locret_126B3
loc_12676:
  ; XREF IN: 0x0001265C(Code_Near_Jump)
  00012676  26A9              sub     AR2, AR1
  00012678  3C2A              mov     #2, AR2
  0001267A  12A494            cmpu    AR2 < AR1, TC1
  0001267D  21                || nop
  0001267E  046432            bcc     locret_126B3, TC1  ; XREF OUT: 0x000126B3:locret_126B3
loc_12681:
  ; XREF IN: 0x00012672(Code_Near_Jump)
  00012681  6319              bcc     loc_12689, AR1 != #0  ; XREF OUT: 0x00012689:loc_12689
loc_12683:
  ; XREF IN: 0x00012663(Code_Near_Jump)
  00012683  E63100018B64      mov     #0, *(#word_316C8)  ; XREF OUT: 0x000316C8:word_316C8
loc_12689:
  ; XREF IN: 0x00012681(Code_Near_Jump)
  00012689  46B3              bset    INTM
  0001268B  20                nop
  0001268C  20                nop
  0001268D  20                nop
  0001268E  20                nop
  0001268F  20                nop
  00012690  A9511C0A          mov     port(#1C0Ah), AR1
  00012694  EC1890            bset    @0Ch, AR1
  00012697  C9511C0A          mov     AR1, port(#1C0Ah)
  0001269B  46B2              bclr    INTM
  0001269D  4A14              b       locret_126B3  ; XREF OUT: 0x000126B3:locret_126B3
loc_1269F:
  ; XREF IN: 0x0001264B(Code_Near_Jump)
  0001269F  46B3              bset    INTM
  000126A1  20                nop
  000126A2  20                nop
  000126A3  20                nop
  000126A4  20                nop
  000126A5  20                nop
  000126A6  A9511C0A          mov     port(#1C0Ah), AR1
  000126AA  EC1890            bset    @0Ch, AR1
  000126AD  C9511C0A          mov     AR1, port(#1C0Ah)
  000126B1  46B2              bclr    INTM
locret_126B3:
  ; XREF IN: 0x00012674(Code_Near_Jump), 0x0001267E(Code_Near_Jump), 0x0001269D(Code_Near_Jump)
  000126B3  4804              ret
