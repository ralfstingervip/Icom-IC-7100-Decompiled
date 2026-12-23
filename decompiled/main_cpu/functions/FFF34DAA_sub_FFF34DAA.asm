; ============================================================================
; Function: sub_FFF34DAA
; Address:  0xFFF34DAA - 0xFFF34DB4 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BC84 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF34DAA:
  ; XREF IN: 0xFFF1BC84(Code_Near_Call)
  FFF34DAA  FB4236340000      mov.l   #byte_3436, r4  ; XREF OUT: 0x00003436:byte_3436
  FFF34DB0  F84500            mov.w   #0, [r4]
  FFF34DB3  02                rts
