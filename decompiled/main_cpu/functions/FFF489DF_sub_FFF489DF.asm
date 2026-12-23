; ============================================================================
; Function: sub_FFF489DF
; Address:  0xFFF489DF - 0xFFF489EB (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24E84 (sub_FFF24E6D) [Code_Near_Call]
; ============================================================================

sub_FFF489DF:
  ; XREF IN: 0xFFF24E84(Code_Near_Call)
  FFF489DF  FB42100B0000      mov.l   #byte_B10, r4  ; XREF OUT: 0x00000B10:byte_B10
  FFF489E5  B0C1              movu.b  2[r4], r1
  FFF489E7  3C4200            mov.b   #0, 2[r4]
  FFF489EA  02                rts
