; ============================================================================
; Function: sub_FFF566FB
; Address:  0xFFF566FB - 0xFFF56705 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B5DE (sub_FFF3B5DE) [Code_Near_Call]
; ============================================================================

sub_FFF566FB:
  ; XREF IN: 0xFFF3B5DE(Code_Near_Call)
  FFF566FB  FB42C4420000      mov.l   #byte_42C4, r4  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56701  59416D            movu.b  6Dh[r4], r1
  FFF56704  02                rts
