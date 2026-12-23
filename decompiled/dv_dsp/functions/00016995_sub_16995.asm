; ============================================================================
; Function: sub_16995
; Address:  0x00016995 - 0x000169AA (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0x000163AC (sub_1638A) [Code_Near_Call]
; Callees (1):
;   -> 0x00016912 (sub_16912) [Code_Near_Call]
; ============================================================================

sub_16995:
  ; XREF IN: 0x000163AC(Code_Near_Call)
  00016995  4EFF              aadd    #-1, SP
  00016997  08FF78            call    sub_16912  ; XREF OUT: 0x00016912:sub_16912
  0001699A  E63101004A48      mov     #1, *(#word_9490)  ; XREF OUT: 0x00009490:word_9490
  000169A0  E63101004A49      mov     #1, *(#word_9492)  ; XREF OUT: 0x00009492:word_9492
  000169A6  4E01              aadd    #1, SP
  000169A8  4804              ret
