; ============================================================================
; Function: sub_12E62
; Address:  0x00012E62 - 0x00012E6C (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0x00016950 (sub_16932) [Code_Near_Call]
; Callees (1):
;   -> 0x00016539 (sub_16539) [Code_Near_Call]
; ============================================================================

sub_12E62:
  ; XREF IN: 0x00016950(Code_Near_Call)
  00012E62  4EFF              aadd    #-1, SP
  00012E64  6C016539          call    sub_16539  ; XREF OUT: 0x00016539:sub_16539
  00012E68  4E01              aadd    #1, SP
  00012E6A  4804              ret
