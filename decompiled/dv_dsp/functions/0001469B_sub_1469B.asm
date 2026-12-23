; ============================================================================
; Function: sub_1469B
; Address:  0x0001469B - 0x000146EF (size=84 bytes, chunks=1)
; Callers (2):
;   <- 0x0001630A (sub_1623F) [Code_Near_Call]
;   <- 0x0001633A (sub_1623F) [Code_Near_Call]
; Callees (3):
;   -> 0x000129A2 (sub_129A2) [Code_Near_Call]
;   -> 0x0001463B (sub_1463B) [Code_Near_Call]
;   -> 0x00014E7A (sub_14E7A) [Code_Near_Call]
; ============================================================================

sub_1469B:
  ; XREF IN: 0x0001630A(Code_Near_Call), 0x0001633A(Code_Near_Call)
  0001469B  4EFF              aadd    #-1, SP
  0001469D  E6310000191A      mov     #0, *(#word_3234)  ; XREF OUT: 0x00003234:word_3234
  000146A3  E63100001918      mov     #0, *(#word_3230)  ; XREF OUT: 0x00003230:word_3230
  000146A9  EC31BE001900      amar    *(#word_3200), XAR3  ; XREF OUT: 0x00003200:word_3200
  000146AF  4C07              rpt     #7
  000146B1  E66300            mov     #0, *AR3+
  000146B4  A931001900        mov     *(#word_3200), AR1  ; XREF OUT: 0x00003200:word_3200
  000146B9  7A00000A          mov     #0 << #16, AC0
  000146BD  7DFFFF19          and     #0FFFFh, AR1, AC1
  000146C1  7E010000          or      #100h, AC0, AC0
  000146C5  2410              add     AC1, AC0
  000146C7  900B              mov     AC0, XAR3
  000146C9  4019              add     #1, AR1
  000146CB  C931001900        mov     AR1, *(#word_3200)  ; XREF OUT: 0x00003200:word_3200
  000146D0  A931001915        mov     *(#word_322A), AR1  ; XREF OUT: 0x0000322A:word_322A
  000146D5  C961              mov     AR1, *AR3
  000146D7  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  000146DC  6499              bcc     loc_146E7, AR1 != #0  ; XREF OUT: 0x000146E7:loc_146E7
  000146DE  6C0129A2          call    sub_129A2  ; XREF OUT: 0x000129A2:sub_129A2
  000146E2  08FF56            call    sub_1463B  ; XREF OUT: 0x0001463B:sub_1463B
  000146E5  4A04              b       loc_146EB  ; XREF OUT: 0x000146EB:loc_146EB
loc_146E7:
  ; XREF IN: 0x000146DC(Code_Near_Jump)
  000146E7  6C014E7A          call    sub_14E7A  ; XREF OUT: 0x00014E7A:sub_14E7A
loc_146EB:
  ; XREF IN: 0x000146E5(Code_Near_Jump)
  000146EB  4E01              aadd    #1, SP
  000146ED  4804              ret
