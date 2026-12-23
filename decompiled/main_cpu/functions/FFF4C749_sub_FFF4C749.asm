; ============================================================================
; Function: sub_FFF4C749
; Address:  0xFFF4C749 - 0xFFF4C753 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF317F2 (sub_FFF317E5) [Code_Near_Call]
; ============================================================================

sub_FFF4C749:
  ; XREF IN: 0xFFF317F2(Code_Near_Call)
  FFF4C749  FB42B83A0000      mov.l   #byte_3AB8, r4  ; XREF OUT: 0x00003AB8:byte_3AB8
  FFF4C74F  594170            movu.b  70h[r4], r1
  FFF4C752  02                rts
