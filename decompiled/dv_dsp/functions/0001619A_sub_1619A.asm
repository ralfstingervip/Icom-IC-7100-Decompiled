; ============================================================================
; Function: sub_1619A
; Address:  0x0001619A - 0x000161FC (size=98 bytes, chunks=1)
; Callers (4):
;   <- 0x0001343B (sub_133B3) [Code_Near_Call]
;   <- 0x00013791 (sub_133B3) [Code_Near_Call]
;   <- 0x000163E3 (sub_1638A) [Code_Near_Call]
;   <- 0x00016954 (sub_16932) [Code_Near_Call]
; Callees (12):
;   -> 0x0001689E (sub_1689E) [Code_Near_Call]
;   -> 0x00014AC5 (sub_14AC5) [Code_Near_Call]
;   -> 0x000146EF (sub_146EF) [Code_Near_Call]
;   -> 0x00015CF2 (sub_15CF2) [Code_Near_Call]
;   -> 0x00014AE7 (sub_14AE7) [Code_Near_Call]
;   -> 0x00015A36 (sub_15A36) [Code_Near_Call]
;   -> 0x00012E84 (sub_12E84) [Code_Near_Call]
;   -> 0x000138FE (sub_138FE) [Code_Near_Call]
;   -> 0x0001295E (sub_1295E) [Code_Near_Call]
;   -> 0x00012DCC (sub_12DCC) [Code_Near_Call]
;   -> 0x00016B1D (sub_16B1D) [Code_Near_Call]
;   -> 0x0001618D (sub_1618D) [Code_Near_Call]
; ============================================================================

sub_1619A:
  ; XREF IN: 0x0001343B(Code_Near_Call), 0x00013791(Code_Near_Call), 0x000163E3(Code_Near_Call), 0x00016954(Code_Near_Call)
  0001619A  4EFF              aadd    #-1, SP
  0001619C  6C01689E          call    sub_1689E  ; XREF OUT: 0x0001689E:sub_1689E
  000161A0  6C014AC5          call    sub_14AC5  ; XREF OUT: 0x00014AC5:sub_14AC5
  000161A4  6C0146EF          call    sub_146EF  ; XREF OUT: 0x000146EF:sub_146EF
  000161A8  6C015CF2          call    sub_15CF2  ; XREF OUT: 0x00015CF2:sub_15CF2
  000161AC  F0310003004A30    cmp     *(#word_9460) == #3, TC1  ; XREF OUT: 0x00009460:word_9460
  000161B3  04741E            bcc     loc_161D4, !TC1  ; XREF OUT: 0x000161D4:loc_161D4
  000161B6  E63100004A2D      mov     #0, *(#word_945A)  ; XREF OUT: 0x0000945A:word_945A
  000161BC  E63100004A2C      mov     #0, *(#word_9458)  ; XREF OUT: 0x00009458:word_9458
  000161C2  6C014AE7          call    sub_14AE7  ; XREF OUT: 0x00014AE7:sub_14AE7
  000161C6  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  000161CB  040919            bcc     loc_161E7, AR1 == #0  ; XREF OUT: 0x000161E7:loc_161E7
  000161CE  6C015A36          call    sub_15A36  ; XREF OUT: 0x00015A36:sub_15A36
  000161D2  4A13              b       loc_161E7  ; XREF OUT: 0x000161E7:loc_161E7
loc_161D4:
  ; XREF IN: 0x000161B3(Code_Near_Jump)
  000161D4  EC31BE004A1C      amar    *(#word_9438), XAR3  ; XREF OUT: 0x00009438:word_9438
  000161DA  4C11              rpt     #11h
  000161DC  E66300            mov     #0, *AR3+
  000161DF  6C012E84          call    sub_12E84  ; XREF OUT: 0x00012E84:sub_12E84
  000161E3  6C0138FE          call    sub_138FE  ; XREF OUT: 0x000138FE:sub_138FE
loc_161E7:
  ; XREF IN: 0x000161CB(Code_Near_Jump), 0x000161D2(Code_Near_Jump)
  000161E7  6C01295E          call    sub_1295E  ; XREF OUT: 0x0001295E:sub_1295E
  000161EB  6C012DCC          call    sub_12DCC  ; XREF OUT: 0x00012DCC:sub_12DCC
  000161EF  6C016B1D          call    sub_16B1D  ; XREF OUT: 0x00016B1D:sub_16B1D
  000161F3  3C14              mov     #1, T0
  000161F5  08FF95            call    sub_1618D  ; XREF OUT: 0x0001618D:sub_1618D
  000161F8  4E01              aadd    #1, SP
  000161FA  4804              ret
