; ============================================================================
; Function: sub_11E26
; Address:  0x00011E26 - 0x00011E35 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0x00015AA7 (sub_15A70) [Code_Near_Call]
; Callees (1):
;   -> 0x00011E14 (sub_11E14) [Code_Near_Call]
; ============================================================================

sub_11E26:
  ; XREF IN: 0x00015AA7(Code_Near_Call)
  00011E26  4EFF              aadd    #-1, SP
  00011E28  08FFE9            call    sub_11E14  ; XREF OUT: 0x00011E14:sub_11E14
  00011E2B  E6311500479F      mov     #15h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  00011E31  4E01              aadd    #1, SP
  00011E33  4804              ret
