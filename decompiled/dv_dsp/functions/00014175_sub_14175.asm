; ============================================================================
; Function: sub_14175
; Address:  0x00014175 - 0x00014198 (size=35 bytes, chunks=1)
; ============================================================================

sub_14175:
  00014175  A931002D00        mov     *(#word_5A00), AR1  ; XREF OUT: 0x00005A00:word_5A00
  0001417A  129044            cmpu    AR1 == T0, TC1
  0001417D  21                || nop
  0001417E  046415            bcc     locret_14196, TC1  ; XREF OUT: 0x00014196:locret_14196
  00014181  C431002D00        mov     T0, *(#word_5A00)  ; XREF OUT: 0x00005A00:word_5A00
  00014186  9604              xcc     T0 == #0
  00014188  E63100002CFF      mov     #0, *(#word_59FE)  ; XREF OUT: 0x000059FE:word_59FE
  0001418E  9614              xcc     T0 != #0
  00014190  E63103002CFF      mov     #3, *(#word_59FE)  ; XREF OUT: 0x000059FE:word_59FE
locret_14196:
  ; XREF IN: 0x0001417E(Code_Near_Jump)
  00014196  4804              ret
