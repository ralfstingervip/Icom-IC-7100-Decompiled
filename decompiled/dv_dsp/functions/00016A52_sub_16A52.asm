; ============================================================================
; Function: sub_16A52
; Address:  0x00016A52 - 0x00016A5A (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0x000132EB (sub_12EBC) [Code_Near_Call]
;   <- 0x00016C28 (sub_16C1E) [Code_Near_Call]
; ============================================================================

sub_16A52:
  ; XREF IN: 0x000132EB(Code_Near_Call), 0x00016C28(Code_Near_Call)
  00016A52  EC318E004A37      amar    *(#word_946E), XAR0  ; XREF OUT: 0x0000946E:word_946E
  00016A58  4804              ret
