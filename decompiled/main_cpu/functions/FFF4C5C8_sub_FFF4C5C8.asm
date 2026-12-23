; ============================================================================
; Function: sub_FFF4C5C8
; Address:  0xFFF4C5C8 - 0xFFF4C5D2 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B4D3 (sub_FFF3B4A0) [Code_Near_Call]
; ============================================================================

sub_FFF4C5C8:
  ; XREF IN: 0xFFF3B4D3(Code_Near_Call)
  FFF4C5C8  FB42FA390000      mov.l   #byte_39FA, r4  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C5CE  5D4148            movu.w  90h[r4], r1
  FFF4C5D1  02                rts
