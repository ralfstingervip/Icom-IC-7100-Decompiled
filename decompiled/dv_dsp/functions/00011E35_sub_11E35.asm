; ============================================================================
; Function: sub_11E35
; Address:  0x00011E35 - 0x00011E4A (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0x00015A8E (sub_15A70) [Code_Near_Call]
; Callees (1):
;   -> 0x00011E14 (sub_11E14) [Code_Near_Call]
; ============================================================================

sub_11E35:
  ; XREF IN: 0x00015A8E(Code_Near_Call)
  00011E35  4EFF              aadd    #-1, SP
  00011E37  08FFDA            call    sub_11E14  ; XREF OUT: 0x00011E14:sub_11E14
  00011E3A  E631030047A1      mov     #3, *(#word_8F42)  ; XREF OUT: 0x00008F42:word_8F42
  00011E40  E6311700479F      mov     #17h, *(#word_8F3E)  ; XREF OUT: 0x00008F3E:word_8F3E
  00011E46  4E01              aadd    #1, SP
  00011E48  4804              ret
