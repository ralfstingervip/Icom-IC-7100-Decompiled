; ============================================================================
; Function: sub_157BB
; Address:  0x000157BB - 0x000157E1 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0x0001633E (sub_1623F) [Code_Near_Call]
; Callees (2):
;   -> 0x00010B8E (sub_10B8E) [Code_Near_Call]
;   -> 0x0001432E (sub_1432E) [Code_Near_Call]
; ============================================================================

sub_157BB:
  ; XREF IN: 0x0001633E(Code_Near_Call)
  000157BB  4EFF              aadd    #-1, SP
  000157BD  EC31BE00497A      amar    *(#word_92F4), XAR3  ; XREF OUT: 0x000092F4:word_92F4
  000157C3  4C62              rpt     #62h
  000157C5  E66300            mov     #0, *AR3+
  000157C8  EC31BE0049E8      amar    *(#word_93D0), XAR3  ; XREF OUT: 0x000093D0:word_93D0
  000157CE  4C05              rpt     #5
  000157D0  E66300            mov     #0, *AR3+
  000157D3  3C04              mov     #0, T0
  000157D5  6C010B8E          call    sub_10B8E  ; XREF OUT: 0x00010B8E:sub_10B8E
  000157D9  6C01432E          call    sub_1432E  ; XREF OUT: 0x0001432E:sub_1432E
  000157DD  4E01              aadd    #1, SP
  000157DF  4804              ret
