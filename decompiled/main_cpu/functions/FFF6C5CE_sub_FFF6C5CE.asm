; ============================================================================
; Function: sub_FFF6C5CE
; Address:  0xFFF6C5CE - 0xFFF6C5D9 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C7B7 (sub_FFF6C663) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BFB8 (sub_FFF6BFB8) [Code_Near_Jump]
; ============================================================================

sub_FFF6C5CE:
  ; XREF IN: 0xFFF6C7B7(Code_Near_Call)
  FFF6C5CE  FB32C87AF8FF      mov.l   #byte_FFF87AC8, r3; BE32 data -> 0xFFF9F36A  ; XREF OUT: 0xFFF87AC8:byte_FFF87AC8
  FFF6C5D4  5B22              movu.b  r2, r2
  FFF6C5D6  38E2F9            bra.w   sub_FFF6BFB8  ; XREF OUT: 0xFFF6BFB8:sub_FFF6BFB8
