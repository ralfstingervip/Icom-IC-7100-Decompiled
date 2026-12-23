; ============================================================================
; Function: sub_12256
; Address:  0x00012256 - 0x0001226F (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0x00013774 (sub_133B3) [Code_Near_Call]
; Callees (2):
;   -> 0x0001463B (sub_1463B) [Code_Near_Call]
;   -> 0x00014B09 (sub_14B09) [Code_Near_Call]
; ============================================================================

sub_12256:
  ; XREF IN: 0x00013774(Code_Near_Call)
  00012256  4EFF              aadd    #-1, SP
  00012258  EC31BE0182E2      amar    *(#word_305C4), XAR3  ; XREF OUT: 0x000305C4:word_305C4
  0001225E  4CAB              rpt     #0ABh
  00012260  E66300            mov     #0, *AR3+
  00012263  6C01463B          call    sub_1463B  ; XREF OUT: 0x0001463B:sub_1463B
  00012267  6C014B09          call    sub_14B09  ; XREF OUT: 0x00014B09:sub_14B09
  0001226B  4E01              aadd    #1, SP
  0001226D  4804              ret
