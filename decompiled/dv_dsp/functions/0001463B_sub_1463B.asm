; ============================================================================
; Function: sub_1463B
; Address:  0x0001463B - 0x00014686 (size=75 bytes, chunks=1)
; Callers (7):
;   <- 0x00012263 (sub_12256) [Code_Near_Call]
;   <- 0x00012283 (sub_1226F) [Code_Near_Call]
;   <- 0x000122AC (sub_1228B) [Code_Near_Call]
;   <- 0x00013741 (sub_133B3) [Code_Near_Call]
;   <- 0x00014694 (sub_14686) [Code_Near_Call]
;   <- 0x000146E2 (sub_1469B) [Code_Near_Call]
;   <- 0x00014CF1 (sub_14CEA) [Code_Near_Call]
; ============================================================================

sub_1463B:
  ; XREF IN: 0x00012263(Code_Near_Call), 0x00012283(Code_Near_Call), 0x000122AC(Code_Near_Call), 0x00013741(Code_Near_Call), 0x00014694(Code_Near_Call), 0x000146E2(Code_Near_Call), 0x00014CF1(Code_Near_Call)
  0001463B  A931004A2C        mov     *(#word_9458), AR1  ; XREF OUT: 0x00009458:word_9458
  00014640  6519              bcc     loc_1464C, AR1 != #0  ; XREF OUT: 0x0001464C:loc_1464C
  00014642  A931004A1F        mov     *(#word_943E), AR1  ; XREF OUT: 0x0000943E:word_943E
  00014647  04191F            bcc     loc_14669, AR1 != #0  ; XREF OUT: 0x00014669:loc_14669
  0001464A  4A33              b       loc_1467F  ; XREF OUT: 0x0001467F:loc_1467F
loc_1464C:
  ; XREF IN: 0x00014640(Code_Near_Jump)
  0001464C  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  00014651  6719              bcc     loc_14661, AR1 != #0  ; XREF OUT: 0x00014661:loc_14661
  00014653  3C19              mov     #1, AR1
  00014655  F0310001001918    cmp     *(#word_3230) == #1, TC1  ; XREF OUT: 0x00003230:word_3230
  0001465C  047415            bcc     loc_14674, !TC1  ; XREF OUT: 0x00014674:loc_14674
  0001465F  4A1E              b       loc_1467F  ; XREF OUT: 0x0001467F:loc_1467F
loc_14661:
  ; XREF IN: 0x00014651(Code_Near_Jump)
  00014661  A93100191A        mov     *(#word_3234), AR1  ; XREF OUT: 0x00003234:word_3234
  00014666  040916            bcc     loc_1467F, AR1 == #0  ; XREF OUT: 0x0001467F:loc_1467F
loc_14669:
  ; XREF IN: 0x00014647(Code_Near_Jump)
  00014669  AA31001918        mov     *(#word_3230), AR2  ; XREF OUT: 0x00003230:word_3230
  0001466E  12A090            cmp     AR2 == AR1, TC1
  00014671  21                || nop
  00014672  65E4              bcc     loc_1467F, TC1  ; XREF OUT: 0x0001467F:loc_1467F
loc_14674:
  ; XREF IN: 0x0001465C(Code_Near_Jump)
  00014674  EC31BE00190E      amar    *(#word_321C), XAR3  ; XREF OUT: 0x0000321C:word_321C
  0001467A  4C01              rpt     #1
  0001467C  E66300            mov     #0, *AR3+
loc_1467F:
  ; XREF IN: 0x0001464A(Code_Near_Jump), 0x0001465F(Code_Near_Jump), 0x00014666(Code_Near_Jump), 0x00014672(Code_Near_Jump)
  0001467F  C931001918        mov     AR1, *(#word_3230)  ; XREF OUT: 0x00003230:word_3230
  00014684  4804              ret
