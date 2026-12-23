; ============================================================================
; Function: sub_14615
; Address:  0x00014615 - 0x0001463B (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0x0001625D (sub_1623F) [Code_Near_Call]
; ============================================================================

sub_14615:
  ; XREF IN: 0x0001625D(Code_Near_Call)
  00014615  3C04              mov     #0, T0
  00014617  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  0001461C  6499              bcc     loc_14627, AR1 != #0  ; XREF OUT: 0x00014627:loc_14627
  0001461E  A931001907        mov     *(#word_320E), AR1  ; XREF OUT: 0x0000320E:word_320E
  00014623  3C14              mov     #1, T0
  00014625  9E89              xccpart AR1 == #0
loc_14627:
  ; XREF IN: 0x0001461C(Code_Near_Jump)
  00014627  F0310001001905    cmp     *(#word_320A) == #1, TC1  ; XREF OUT: 0x0000320A:word_320A
  0001462E  63E4              bcc     loc_14637, TC1  ; XREF OUT: 0x00014637:loc_14637
  00014630  A931004A2E        mov     *(#word_945C), AR1  ; XREF OUT: 0x0000945C:word_945C
  00014635  6109              bcc     locret_14639, AR1 == #0  ; XREF OUT: 0x00014639:locret_14639
loc_14637:
  ; XREF IN: 0x0001462E(Code_Near_Jump)
  00014637  3C14              mov     #1, T0
locret_14639:
  ; XREF IN: 0x00014635(Code_Near_Jump)
  00014639  4804              ret
