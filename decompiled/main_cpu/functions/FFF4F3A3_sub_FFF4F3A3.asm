; ============================================================================
; Function: sub_FFF4F3A3
; Address:  0xFFF4F3A3 - 0xFFF4F3B3 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF504E2 (sub_FFF5044E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F342 (sub_FFF4F342) [Code_Near_Jump]
; ============================================================================

sub_FFF4F3A3:
  ; XREF IN: 0xFFF504E2(Code_Near_Call)
  FFF4F3A3  EF15              mov.l   r1, r5
  FFF4F3A5  EF23              mov.l   r2, r3
  FFF4F3A7  FB1208E70000      mov.l   #byte_E708, r1  ; XREF OUT: 0x0000E708:byte_E708
  FFF4F3AD  EF52              mov.l   r5, r2
  FFF4F3AF  5B33              movu.b  r3, r3
  FFF4F3B1  2E91              bra.b   sub_FFF4F342  ; XREF OUT: 0xFFF4F342:sub_FFF4F342
