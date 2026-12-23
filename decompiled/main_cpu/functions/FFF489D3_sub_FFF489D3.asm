; ============================================================================
; Function: sub_FFF489D3
; Address:  0xFFF489D3 - 0xFFF489DF (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24E7F (sub_FFF24E6D) [Code_Near_Call]
; ============================================================================

sub_FFF489D3:
  ; XREF IN: 0xFFF24E7F(Code_Near_Call)
  FFF489D3  FB42100B0000      mov.l   #byte_B10, r4  ; XREF OUT: 0x00000B10:byte_B10
  FFF489D9  B049              movu.b  1[r4], r1
  FFF489DB  3C4100            mov.b   #0, 1[r4]
  FFF489DE  02                rts
