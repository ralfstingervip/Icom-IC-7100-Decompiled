; ============================================================================
; Function: sub_140ED
; Address:  0x000140ED - 0x0001411E (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0x000163C0 (sub_1638A) [Code_Near_Call]
; Callees (2):
;   -> 0x000140BF (sub_140BF) [Code_Near_Call]
;   -> 0x000140A4 (sub_140A4) [Code_Near_Call]
; ============================================================================

sub_140ED:
  ; XREF IN: 0x000163C0(Code_Near_Call)
  000140ED  4EFF              aadd    #-1, SP
  000140EF  EC31BE001924      amar    *(#word_3248), XAR3  ; XREF OUT: 0x00003248:word_3248
  000140F5  0C14D5            rpt     #14D5h
  000140F8  E66300            mov     #0, *AR3+
  000140FB  08FFC1            call    sub_140BF  ; XREF OUT: 0x000140BF:sub_140BF
  000140FE  08FFA3            call    sub_140A4  ; XREF OUT: 0x000140A4:sub_140A4
  00014101  FB311840002DF6    mov     #1840h, *(#word_5BEC)  ; XREF OUT: 0x00005BEC:word_5BEC
  00014108  E63100002DF9      mov     #0, *(#word_5BF2)  ; XREF OUT: 0x00005BF2:word_5BF2
  0001410E  E63100002DF7      mov     #0, *(#word_5BEE)  ; XREF OUT: 0x00005BEE:word_5BEE
  00014114  E63100002DF8      mov     #0, *(#word_5BF0)  ; XREF OUT: 0x00005BF0:word_5BF0
  0001411A  4E01              aadd    #1, SP
  0001411C  4804              ret
