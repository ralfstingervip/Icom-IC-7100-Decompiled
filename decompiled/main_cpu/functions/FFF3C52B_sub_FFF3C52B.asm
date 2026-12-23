; ============================================================================
; Function: sub_FFF3C52B
; Address:  0xFFF3C52B - 0xFFF3C536 (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF3C52B:
  FFF3C52B  FB52AE360000      mov.l   #byte_36AE, r5  ; XREF OUT: 0x000036AE:byte_36AE
  FFF3C531  5C51              movu.w  [r5], r1
  FFF3C533  38BAFB            bra.w   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
