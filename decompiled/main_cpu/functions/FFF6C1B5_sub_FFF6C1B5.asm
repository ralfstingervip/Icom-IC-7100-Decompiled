; ============================================================================
; Function: sub_FFF6C1B5
; Address:  0xFFF6C1B5 - 0xFFF6C1C0 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C687 (sub_FFF6C663) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BFB8 (sub_FFF6BFB8) [Code_Near_Jump]
; ============================================================================

sub_FFF6C1B5:
  ; XREF IN: 0xFFF6C687(Code_Near_Call)
  FFF6C1B5  FB32787AF8FF      mov.l   #byte_FFF87A78, r3; BE32 data -> 0xFFF9F2E8  ; XREF OUT: 0xFFF87A78:byte_FFF87A78
  FFF6C1BB  5B22              movu.b  r2, r2
  FFF6C1BD  38FBFD            bra.w   sub_FFF6BFB8  ; XREF OUT: 0xFFF6BFB8:sub_FFF6BFB8
