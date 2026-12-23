; ============================================================================
; Function: sub_16CE1
; Address:  0x00016CE1 - 0x00016CEB (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0x0001416D (sub_1414E) [Code_Near_Call]
; Callees (1):
;   -> 0x00024D41 (sub_24D41) [Code_Near_Call]
; ============================================================================

sub_16CE1:
  ; XREF IN: 0x0001416D(Code_Near_Call)
  00016CE1  4EFF              aadd    #-1, SP
  00016CE3  6C024D41          call    sub_24D41  ; XREF OUT: 0x00024D41:sub_24D41
  00016CE7  4E01              aadd    #1, SP
  00016CE9  4804              ret
