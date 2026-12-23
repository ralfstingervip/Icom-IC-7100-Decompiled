; ============================================================================
; Function: sub_FFF4C5BE
; Address:  0xFFF4C5BE - 0xFFF4C5C8 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B4C3 (sub_FFF3B4A0) [Code_Near_Call]
; ============================================================================

sub_FFF4C5BE:
  ; XREF IN: 0xFFF3B4C3(Code_Near_Call)
  FFF4C5BE  FB42FA390000      mov.l   #byte_39FA, r4  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C5C4  5D4147            movu.w  8Eh[r4], r1
  FFF4C5C7  02                rts
