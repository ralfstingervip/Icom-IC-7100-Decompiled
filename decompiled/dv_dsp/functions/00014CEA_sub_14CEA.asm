; ============================================================================
; Function: sub_14CEA
; Address:  0x00014CEA - 0x00014CF8 (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0x00015959 (sub_157E1) [Code_Near_Call]
;   <- 0x00015965 (sub_157E1) [Code_Near_Call]
; Callees (1):
;   -> 0x0001463B (sub_1463B) [Code_Near_Call]
; ============================================================================

sub_14CEA:
  ; XREF IN: 0x00015959(Code_Near_Call), 0x00015965(Code_Near_Call)
  00014CEA  4EFF              aadd    #-1, SP
  00014CEC  C43100191A        mov     T0, *(#word_3234)  ; XREF OUT: 0x00003234:word_3234
  00014CF1  08F947            call    sub_1463B  ; XREF OUT: 0x0001463B:sub_1463B
  00014CF4  4E01              aadd    #1, SP
  00014CF6  4804              ret
