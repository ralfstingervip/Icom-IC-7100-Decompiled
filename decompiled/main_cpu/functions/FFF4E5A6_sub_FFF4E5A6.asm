; ============================================================================
; Function: sub_FFF4E5A6
; Address:  0xFFF4E5A6 - 0xFFF4E5B0 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BF96 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF4E5A6:
  ; XREF IN: 0xFFF1BF96(Code_Near_Call)
  FFF4E5A6  FB4270080000      mov.l   #byte_870, r4  ; XREF OUT: 0x00000870:byte_870
  FFF4E5AC  F84400            mov.b   #0, [r4]
  FFF4E5AF  02                rts
