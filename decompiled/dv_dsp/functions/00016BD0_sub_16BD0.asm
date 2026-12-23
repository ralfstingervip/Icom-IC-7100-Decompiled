; ============================================================================
; Function: sub_16BD0
; Address:  0x00016BD0 - 0x00016BDE (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0x0001357D (sub_133B3) [Code_Near_Call]
; Callees (1):
;   -> 0x00016B6E (sub_16B6E) [Code_Near_Call]
; ============================================================================

sub_16BD0:
  ; XREF IN: 0x0001357D(Code_Near_Call)
  00016BD0  4EFF              aadd    #-1, SP
  00016BD2  C431004A3E        mov     T0, *(#word_947C)  ; XREF OUT: 0x0000947C:word_947C
  00016BD7  08FF94            call    sub_16B6E  ; XREF OUT: 0x00016B6E:sub_16B6E
  00016BDA  4E01              aadd    #1, SP
  00016BDC  4804              ret
