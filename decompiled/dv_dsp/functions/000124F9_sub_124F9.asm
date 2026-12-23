; ============================================================================
; Function: sub_124F9
; Address:  0x000124F9 - 0x00012517 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0x00014D83 (sub_14CF8) [Code_Near_Call]
; ============================================================================

sub_124F9:
  ; XREF IN: 0x00014D83(Code_Near_Call)
  000124F9  3C04              mov     #0, T0
  000124FB  A931018B5E        mov     *(#word_316BC), AR1  ; XREF OUT: 0x000316BC:word_316BC
  00012500  040912            bcc     locret_12515, AR1 == #0  ; XREF OUT: 0x00012515:locret_12515
  00012503  A931018B60        mov     *(#word_316C0), AR1  ; XREF OUT: 0x000316C0:word_316C0
  00012508  AA31018B5F        mov     *(#word_316BE), AR2  ; XREF OUT: 0x000316BE:word_316BE
  0001250D  12A094            cmpu    AR2 == AR1, TC1
  00012510  21                || nop
  00012511  3C14              mov     #1, T0
  00012513  9EF4              xccpart !TC1
locret_12515:
  ; XREF IN: 0x00012500(Code_Near_Jump)
  00012515  4804              ret
