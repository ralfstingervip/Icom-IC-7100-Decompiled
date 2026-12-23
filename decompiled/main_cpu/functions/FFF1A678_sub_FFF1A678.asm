; ============================================================================
; Function: sub_FFF1A678
; Address:  0xFFF1A678 - 0xFFF1A68E (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0868B (sub_FFF0860D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A63C (sub_FFF1A63C) [Code_Near_Call]
; ============================================================================

sub_FFF1A678:
  ; XREF IN: 0xFFF0868B(Code_Near_Call)
  FFF1A678  7EA6              push.l  r6
  FFF1A67A  EF16              mov.l   r1, r6
  FFF1A67C  5B21              movu.b  r2, r1
  FFF1A67E  39BEFF            bsr.w   sub_FFF1A63C  ; XREF OUT: 0xFFF1A63C:sub_FFF1A63C
  FFF1A681  C316              mov.b   r6, [r1]
  FFF1A683  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1A689  F054              bset    #4, [r5].b
  FFF1A68B  3F6601            rtsd    #4, r6-r6
