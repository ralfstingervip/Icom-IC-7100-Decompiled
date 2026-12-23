; ============================================================================
; Function: sub_124DB
; Address:  0x000124DB - 0x000124F9 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0x00012827 (sub_12737) [Code_Near_Call]
; ============================================================================

sub_124DB:
  ; XREF IN: 0x00012827(Code_Near_Call)
  000124DB  3C04              mov     #0, T0
  000124DD  A931018B5E        mov     *(#word_316BC), AR1  ; XREF OUT: 0x000316BC:word_316BC
  000124E2  040912            bcc     locret_124F7, AR1 == #0  ; XREF OUT: 0x000124F7:locret_124F7
  000124E5  A931018B61        mov     *(#word_316C2), AR1  ; XREF OUT: 0x000316C2:word_316C2
  000124EA  AA31018B5F        mov     *(#word_316BE), AR2  ; XREF OUT: 0x000316BE:word_316BE
  000124EF  12A094            cmpu    AR2 == AR1, TC1
  000124F2  21                || nop
  000124F3  3C14              mov     #1, T0
  000124F5  9EF4              xccpart !TC1
locret_124F7:
  ; XREF IN: 0x000124E2(Code_Near_Jump)
  000124F7  4804              ret
