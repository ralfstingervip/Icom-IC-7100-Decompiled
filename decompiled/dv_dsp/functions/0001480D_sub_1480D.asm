; ============================================================================
; Function: sub_1480D
; Address:  0x0001480D - 0x0001483C (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0x0001492E (sub_1486F) [Code_Near_Call]
; ============================================================================

sub_1480D:
  ; XREF IN: 0x0001492E(Code_Near_Call)
  0001480D  A93100191D        mov     *(#word_323A), AR1  ; XREF OUT: 0x0000323A:word_323A
  00014812  7D011099          and     #110h, AR1, AR1
  00014816  6709              bcc     loc_14826, AR1 == #0  ; XREF OUT: 0x00014826:loc_14826
  00014818  760110A8          mov     #110h, AR2
  0001481C  1290A4            cmpu    AR1 == AR2, TC1
  0001481F  21                || nop
  00014820  3C14              mov     #1, T0
  00014822  9EF4              xccpart !TC1
  00014824  6174              bcc     loc_14828, !TC1  ; XREF OUT: 0x00014828:loc_14828
loc_14826:
  ; XREF IN: 0x00014816(Code_Near_Jump)
  00014826  3C04              mov     #0, T0
loc_14828:
  ; XREF IN: 0x00014824(Code_Near_Jump)
  00014828  A93100191D        mov     *(#word_323A), AR1  ; XREF OUT: 0x0000323A:word_323A
  0001482D  5090              sftl    AR1, #1
  0001482F  7D01FF99          and     #1FFh, AR1, AR1
  00014833  2449              add     T0, AR1
  00014835  C93100191D        mov     AR1, *(#word_323A)  ; XREF OUT: 0x0000323A:word_323A
  0001483A  4804              ret
