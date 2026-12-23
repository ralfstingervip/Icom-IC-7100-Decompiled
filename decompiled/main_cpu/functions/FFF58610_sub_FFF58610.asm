; ============================================================================
; Function: sub_FFF58610
; Address:  0xFFF58610 - 0xFFF58628 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5894E (sub_FFF58946) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58894 (sub_FFF58894) [Code_Near_Call]
; ============================================================================

sub_FFF58610:
  ; XREF IN: 0xFFF5894E(Code_Near_Call)
  FFF58610  FB4228F70000      mov.l   #byte_F728, r4  ; XREF OUT: 0x0000F728:byte_F728
  FFF58616  F84401            mov.b   #1, [r4]
  FFF58619  5B22              movu.b  r2, r2
  FFF5861B  397902            bsr.w   sub_FFF58894  ; XREF OUT: 0xFFF58894:sub_FFF58894
  FFF5861E  FB4228F70000      mov.l   #byte_F728, r4  ; XREF OUT: 0x0000F728:byte_F728
  FFF58624  F84400            mov.b   #0, [r4]
  FFF58627  02                rts
