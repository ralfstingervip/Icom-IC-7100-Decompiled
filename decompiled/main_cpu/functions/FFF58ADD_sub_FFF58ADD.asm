; ============================================================================
; Function: sub_FFF58ADD
; Address:  0xFFF58ADD - 0xFFF58AE4 (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5811B (sub_FFF57EA9) [Code_Near_Call]
; ============================================================================

sub_FFF58ADD:
  ; XREF IN: 0xFFF5811B(Code_Near_Call)
  FFF58ADD  FB125E430000      mov.l   #byte_435E, r1  ; XREF OUT: 0x0000435E:byte_435E
  FFF58AE3  02                rts
