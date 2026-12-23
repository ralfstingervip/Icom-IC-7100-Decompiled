; ============================================================================
; Function: sub_10B8E
; Address:  0x00010B8E - 0x00010BE5 (size=87 bytes, chunks=1)
; Callers (1):
;   <- 0x000157D5 (sub_157BB) [Code_Near_Call]
; Callees (1):
;   -> 0x00010AD1 (sub_10AD1) [Code_Near_Call]
; ============================================================================

sub_10B8E:
  ; XREF IN: 0x000157D5(Code_Near_Call)
  00010B8E  4EFF              aadd    #-1, SP
  00010B90  C43100479E        mov     T0, *(#word_8F3C)  ; XREF OUT: 0x00008F3C:word_8F3C
  00010B95  A9310047A8        mov     *(#word_8F50), AR1  ; XREF OUT: 0x00008F50:word_8F50
  00010B9A  041944            bcc     loc_10BE1, AR1 != #0  ; XREF OUT: 0x00010BE1:loc_10BE1
  00010B9D  08FF31            call    sub_10AD1  ; XREF OUT: 0x00010AD1:sub_10AD1
  00010BA0  EC31BE0045A0      amar    *(#word_8B40), XAR3  ; XREF OUT: 0x00008B40:word_8B40
  00010BA6  4C05              rpt     #5
  00010BA8  E66366            mov     #66h, *AR3+
  00010BAB  E631000047AD      mov     #0, *(#word_8F5A)  ; XREF OUT: 0x00008F5A:word_8F5A
  00010BB1  E631000047AA      mov     #0, *(#word_8F54)  ; XREF OUT: 0x00008F54:word_8F54
  00010BB7  E631000047AB      mov     #0, *(#word_8F56)  ; XREF OUT: 0x00008F56:word_8F56
  00010BBD  E631000047AC      mov     #0, *(#word_8F58)  ; XREF OUT: 0x00008F58:word_8F58
  00010BC3  E6310300473B      mov     #3, *(#word_8E76)  ; XREF OUT: 0x00008E76:word_8E76
  00010BC9  E6310100479D      mov     #1, *(#word_8F3A)  ; XREF OUT: 0x00008F3A:word_8F3A
  00010BCF  E63100004737      mov     #0, *(#word_8E6E)  ; XREF OUT: 0x00008E6E:word_8E6E
  00010BD5  E6310000473A      mov     #0, *(#word_8E74)  ; XREF OUT: 0x00008E74:word_8E74
  00010BDB  E631020047A8      mov     #2, *(#word_8F50)  ; XREF OUT: 0x00008F50:word_8F50
loc_10BE1:
  ; XREF IN: 0x00010B9A(Code_Near_Jump)
  00010BE1  4E01              aadd    #1, SP
  00010BE3  4804              ret
