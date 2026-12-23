; ============================================================================
; Function: sub_FFF3E8B1
; Address:  0xFFF3E8B1 - 0xFFF3E8B4 (size=3 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0BCAB (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF3BD16 (sub_FFF3BD16) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3E6A9 (sub_FFF3E6A9) [Code_Near_Jump]
; ============================================================================

sub_FFF3E8B1:
  ; XREF IN: 0xFFF0BCAB(Code_Near_Call), 0xFFF3BD16(Code_Near_Call)
  FFF3E8B1  38F8FD            bra.w   sub_FFF3E6A9  ; XREF OUT: 0xFFF3E6A9:sub_FFF3E6A9
