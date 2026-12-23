; ============================================================================
; Function: sub_14686
; Address:  0x00014686 - 0x0001469B (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0x00016271 (sub_1623F) [Code_Near_Call]
;   <- 0x000162CF (sub_1623F) [Code_Near_Call]
; Callees (1):
;   -> 0x0001463B (sub_1463B) [Code_Near_Call]
; ============================================================================

sub_14686:
  ; XREF IN: 0x00016271(Code_Near_Call), 0x000162CF(Code_Near_Call)
  00014686  4EFF              aadd    #-1, SP
  00014688  E63100001907      mov     #0, *(#word_320E)  ; XREF OUT: 0x0000320E:word_320E
  0001468E  E6310000191A      mov     #0, *(#word_3234)  ; XREF OUT: 0x00003234:word_3234
  00014694  08FFA4            call    sub_1463B  ; XREF OUT: 0x0001463B:sub_1463B
  00014697  4E01              aadd    #1, SP
  00014699  4804              ret
