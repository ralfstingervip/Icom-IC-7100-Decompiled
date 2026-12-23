; ============================================================================
; Function: sub_138CF
; Address:  0x000138CF - 0x000138F1 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0x000163FB (sub_1638A) [Code_Near_Call]
; Callees (2):
;   -> 0x00012EBC (sub_12EBC) [Code_Near_Call]
;   -> 0x0001384F (sub_1384F) [Code_Near_Call]
; ============================================================================

sub_138CF:
  ; XREF IN: 0x000163FB(Code_Near_Call)
  000138CF  4EFF              aadd    #-1, SP
  000138D1  A93100456F        mov     *(#word_8ADE), AR1  ; XREF OUT: 0x00008ADE:word_8ADE
  000138D6  6609              bcc     loc_138E4, AR1 == #0  ; XREF OUT: 0x000138E4:loc_138E4
  000138D8  DC51001C09        btst    #0, port(#1C09h), TC1
  000138DD  65E4              bcc     loc_138EA, TC1  ; XREF OUT: 0x000138EA:loc_138EA
  000138DF  08F5DA            call    sub_12EBC  ; XREF OUT: 0x00012EBC:sub_12EBC
  000138E2  4A06              b       loc_138EA  ; XREF OUT: 0x000138EA:loc_138EA
loc_138E4:
  ; XREF IN: 0x000138D6(Code_Near_Jump)
  000138E4  E63100004570      mov     #0, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
loc_138EA:
  ; XREF IN: 0x000138DD(Code_Near_Jump), 0x000138E2(Code_Near_Jump)
  000138EA  08FF62            call    sub_1384F  ; XREF OUT: 0x0001384F:sub_1384F
  000138ED  4E01              aadd    #1, SP
  000138EF  4804              ret
