; ============================================================================
; Function: sub_15CF2
; Address:  0x00015CF2 - 0x00015D28 (size=54 bytes, chunks=1)
; Callers (1):
;   <- 0x000161A8 (sub_1619A) [Code_Near_Call]
; Callees (1):
;   -> 0x00011E4A (sub_11E4A) [Code_Near_Call]
; ============================================================================

sub_15CF2:
  ; XREF IN: 0x000161A8(Code_Near_Call)
  00015CF2  4EFF              aadd    #-1, SP
  00015CF4  EC31BE00497A      amar    *(#word_92F4), XAR3  ; XREF OUT: 0x000092F4:word_92F4
  00015CFA  4C62              rpt     #62h
  00015CFC  E66300            mov     #0, *AR3+
  00015CFF  EC31BE0049DD      amar    *(#word_93BA), XAR3  ; XREF OUT: 0x000093BA:word_93BA
  00015D05  4C01              rpt     #1
  00015D07  E66300            mov     #0, *AR3+
  00015D0A  EC31BE0049E8      amar    *(#word_93D0), XAR3  ; XREF OUT: 0x000093D0:word_93D0
  00015D10  4C05              rpt     #5
  00015D12  E66300            mov     #0, *AR3+
  00015D15  EC31BE0049DF      amar    *(#word_93BE), XAR3  ; XREF OUT: 0x000093BE:word_93BE
  00015D1B  4C08              rpt     #8
  00015D1D  E66300            mov     #0, *AR3+
  00015D20  6C011E4A          call    sub_11E4A  ; XREF OUT: 0x00011E4A:sub_11E4A
  00015D24  4E01              aadd    #1, SP
  00015D26  4804              ret
