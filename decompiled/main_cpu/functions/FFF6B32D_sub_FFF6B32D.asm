; ============================================================================
; Function: sub_FFF6B32D
; Address:  0xFFF6B32D - 0xFFF6B337 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BFD6 (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF6B32D:
  ; XREF IN: 0xFFF3BFD6(Code_Near_Call)
  FFF6B32D  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6B333  F15647            bset    #6, 47h[r5].b
  FFF6B336  02                rts
