; ============================================================================
; Function: sub_E9FA
; Address:  0x0000E9FA - 0x0000EA08 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0x0000ED6A (sub_ED68) [Code_Near_Call]
; ============================================================================

sub_E9FA:
  ; XREF IN: 0x0000ED6A(Code_Near_Call)
  0000E9FA  EC31BE002B07      amar    *(#word_560E), XAR3  ; XREF OUT: 0x0000560E:word_560E
  0000EA00  0C010C            rpt     #10Ch
  0000EA03  E66300            mov     #0, *AR3+
  0000EA06  4804              ret
