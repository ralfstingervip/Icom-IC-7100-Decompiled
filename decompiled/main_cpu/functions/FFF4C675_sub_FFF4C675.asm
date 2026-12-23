; ============================================================================
; Function: sub_FFF4C675
; Address:  0xFFF4C675 - 0xFFF4C680 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3C06F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF4C675:
  ; XREF IN: 0xFFF3C06F(Code_Near_Call)
  FFF4C675  FB42B83A0000      mov.l   #byte_3AB8, r4  ; XREF OUT: 0x00003AB8:byte_3AB8
  FFF4C67B  F9447000          mov.b   #0, 70h[r4]
  FFF4C67F  02                rts
