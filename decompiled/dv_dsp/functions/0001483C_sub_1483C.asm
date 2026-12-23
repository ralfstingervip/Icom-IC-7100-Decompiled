; ============================================================================
; Function: sub_1483C
; Address:  0x0001483C - 0x0001486F (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0x00014938 (sub_1486F) [Code_Near_Call]
; Callees (1):
;   -> 0x0001665C (sub_1665C) [Code_Near_Call]
; ============================================================================

sub_1483C:
  ; XREF IN: 0x00014938(Code_Near_Call)
  0001483C  4EFF              aadd    #-1, SP
  0001483E  FB005555          mov     #5555h, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00014842  9048              mov     XSP, XAR0
  00014844  A431001903        mov     *(#word_3206), T0  ; XREF OUT: 0x00003206:word_3206
  00014849  7B000194          add     #1, T0, AR1
  0001484D  C931001903        mov     AR1, *(#word_3206)  ; XREF OUT: 0x00003206:word_3206
  00014852  6C01665C          call    sub_1665C  ; XREF OUT: 0x0001665C:sub_1665C
  00014856  760010A8          mov     #10h, AR2
  0001485A  A931001903        mov     *(#word_3206), AR1  ; XREF OUT: 0x00003206:word_3206
  0001485F  1294A4            cmpu    AR1 < AR2, TC1
  00014862  21                || nop
  00014863  9674              xcc     !TC1
  00014865  E63100001903      mov     #0, *(#word_3206)  ; XREF OUT: 0x00003206:word_3206
  0001486B  4E01              aadd    #1, SP
  0001486D  4804              ret
