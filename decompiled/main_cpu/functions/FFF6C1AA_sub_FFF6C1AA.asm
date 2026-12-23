; ============================================================================
; Function: sub_FFF6C1AA
; Address:  0xFFF6C1AA - 0xFFF6C1B5 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C8F3 (sub_FFF6C83B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BFB8 (sub_FFF6BFB8) [Code_Near_Jump]
; ============================================================================

sub_FFF6C1AA:
  ; XREF IN: 0xFFF6C8F3(Code_Near_Call)
  FFF6C1AA  FB32F079F8FF      mov.l   #byte_FFF879F0, r3; BE32 data -> 0xFFF9F30F  ; XREF OUT: 0xFFF879F0:byte_FFF879F0
  FFF6C1B0  5B22              movu.b  r2, r2
  FFF6C1B2  3806FE            bra.w   sub_FFF6BFB8  ; XREF OUT: 0xFFF6BFB8:sub_FFF6BFB8
