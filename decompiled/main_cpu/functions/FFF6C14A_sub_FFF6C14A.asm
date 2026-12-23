; ============================================================================
; Function: sub_FFF6C14A
; Address:  0xFFF6C14A - 0xFFF6C155 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C88B (sub_FFF6C83B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BFB8 (sub_FFF6BFB8) [Code_Near_Jump]
; ============================================================================

sub_FFF6C14A:
  ; XREF IN: 0xFFF6C88B(Code_Near_Call)
  FFF6C14A  FB327879F8FF      mov.l   #byte_FFF87978, r3; BE32 data -> 0xFFF9F2C6  ; XREF OUT: 0xFFF87978:byte_FFF87978
  FFF6C150  5B22              movu.b  r2, r2
  FFF6C152  3866FE            bra.w   sub_FFF6BFB8  ; XREF OUT: 0xFFF6BFB8:sub_FFF6BFB8
