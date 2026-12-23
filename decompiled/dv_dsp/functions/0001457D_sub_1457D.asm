; ============================================================================
; Function: sub_1457D
; Address:  0x0001457D - 0x000145A7 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0x00014D5D (sub_14CF8) [Code_Near_Call]
; ============================================================================

sub_1457D:
  ; XREF IN: 0x00014D5D(Code_Near_Call)
  0001457D  A931002C0A        mov     *(#word_5814), AR1  ; XREF OUT: 0x00005814:word_5814
  00014582  3C04              mov     #0, T0
  00014584  9E89              xccpart AR1 == #0
  00014586  04091C            bcc     locret_145A5, AR1 == #0  ; XREF OUT: 0x000145A5:locret_145A5
  00014589  A931002C07        mov     *(#word_580E), AR1  ; XREF OUT: 0x0000580E:word_580E
  0001458E  AA31002C06        mov     *(#word_580C), AR2  ; XREF OUT: 0x0000580C:word_580C
  00014593  12A094            cmpu    AR2 == AR1, TC1
  00014596  21                || nop
  00014597  3C14              mov     #1, T0
  00014599  9664              xcc     TC1
  0001459B  E63100002C0A      mov     #0, *(#word_5814)  ; XREF OUT: 0x00005814:word_5814
  000145A1  3C04              mov     #0, T0
  000145A3  9EE4              xccpart TC1
locret_145A5:
  ; XREF IN: 0x00014586(Code_Near_Jump)
  000145A5  4804              ret
