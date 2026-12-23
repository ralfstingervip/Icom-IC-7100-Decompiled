; ============================================================================
; Function: sub_FFF56705
; Address:  0xFFF56705 - 0xFFF56713 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3476A (sub_FFF3475A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF56BA0 (sub_FFF56BA0) [Code_Near_Jump]
; ============================================================================

sub_FFF56705:
  ; XREF IN: 0xFFF3476A(Code_Near_Call)
  FFF56705  FB42C5420000      mov.l   #byte_42C5, r4  ; XREF OUT: 0x000042C5:byte_42C5
  FFF5670B  5B25              movu.b  r2, r5
  FFF5670D  FEC542            movu.b  [r5, r4], r2
  FFF56710  389004            bra.w   sub_FFF56BA0  ; XREF OUT: 0xFFF56BA0:sub_FFF56BA0
