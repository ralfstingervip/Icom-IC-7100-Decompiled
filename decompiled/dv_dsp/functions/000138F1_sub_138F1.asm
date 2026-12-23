; ============================================================================
; Function: sub_138F1
; Address:  0x000138F1 - 0x000138FE (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0x000163C4 (sub_1638A) [Code_Near_Call]
; Callees (2):
;   -> 0x00012E84 (sub_12E84) [Code_Near_Call]
;   -> 0x00016539 (sub_16539) [Code_Near_Call]
; ============================================================================

sub_138F1:
  ; XREF IN: 0x000163C4(Code_Near_Call)
  000138F1  4EFF              aadd    #-1, SP
  000138F3  08F58E            call    sub_12E84  ; XREF OUT: 0x00012E84:sub_12E84
  000138F6  6C016539          call    sub_16539  ; XREF OUT: 0x00016539:sub_16539
  000138FA  4E01              aadd    #1, SP
  000138FC  4804              ret
