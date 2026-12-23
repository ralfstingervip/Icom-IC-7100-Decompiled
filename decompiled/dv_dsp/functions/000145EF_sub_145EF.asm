; ============================================================================
; Function: sub_145EF
; Address:  0x000145EF - 0x00014605 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x00013640 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_145EF:
  ; XREF IN: 0x00013640(Code_Near_Call)
  000145EF  E63101004A29      mov     #1, *(#word_9452)  ; XREF OUT: 0x00009452:word_9452
  000145F5  EC31BE017700      amar    *(#word_2EE00), XAR3  ; XREF OUT: 0x0002EE00:word_2EE00
  000145FB  90B0              mov     XAR3, AC0
  000145FD  EB3108001920      mov     AC0, dbl(*(#dword_3240))  ; XREF OUT: 0x00003240:dword_3240
  00014603  4804              ret
