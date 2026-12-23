; ============================================================================
; Function: sub_E4DE
; Address:  0x0000E4DE - 0x0000E51A (size=60 bytes, chunks=1)
; Callers (2):
;   <- 0x0000E556 (sub_E51A) [Code_Near_Call]
;   <- 0x0000EC95 (sub_EBAF) [Code_Near_Call]
; Callees (3):
;   -> 0x0000E479 (sub_E479) [Code_Near_Call]
;   -> 0x0000F1B7 (sub_F1B7) [Code_Near_Call]
;   -> 0x0000ED86 (sub_ED86) [Code_Near_Call]
; ============================================================================

sub_E4DE:
  ; XREF IN: 0x0000E556(Code_Near_Call), 0x0000EC95(Code_Near_Call)
  0000E4DE  4EFF              aadd    #-1, SP
  0000E4E0  E63102002C9D      mov     #2, *(#word_593A)  ; XREF OUT: 0x0000593A:word_593A
  0000E4E6  08FF90            call    sub_E479  ; XREF OUT: 0x0000E479:sub_E479
  0000E4E9  041428            bcc     loc_E514, T0 != #0  ; XREF OUT: 0x0000E514:loc_E514
  0000E4EC  76271048          mov     #2710h, T0
  0000E4F0  6C00F1B7          call    sub_F1B7  ; XREF OUT: 0x0000F1B7:sub_F1B7
  0000E4F4  6C00ED86          call    sub_ED86  ; XREF OUT: 0x0000ED86:sub_ED86
  0000E4F8  E63101002C9C      mov     #1, *(#word_5938)  ; XREF OUT: 0x00005938:word_5938
  0000E4FE  EC31BE010000      amar    *(#word_20000), XAR3  ; XREF OUT: 0x00020000:word_20000
  0000E504  90B0              mov     XAR3, AC0
  0000E506  EB3108002C14      mov     AC0, dbl(*(#dword_5828))  ; XREF OUT: 0x00005828:dword_5828
  0000E50C  E63104002CA0      mov     #4, *(#word_5940)  ; XREF OUT: 0x00005940:word_5940
  0000E512  4A02              b       loc_E516  ; XREF OUT: 0x0000E516:loc_E516
loc_E514:
  ; XREF IN: 0x0000E4E9(Code_Near_Jump), 0x0000E514(Code_Near_Jump)
  0000E514  4A7E              b       loc_E514  ; XREF OUT: 0x0000E514:loc_E514
loc_E516:
  ; XREF IN: 0x0000E512(Code_Near_Jump)
  0000E516  4E01              aadd    #1, SP
  0000E518  4804              ret
