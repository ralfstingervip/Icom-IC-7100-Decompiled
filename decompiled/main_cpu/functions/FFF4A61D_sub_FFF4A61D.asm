; ============================================================================
; Function: sub_FFF4A61D
; Address:  0xFFF4A61D - 0xFFF4A626 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F441 (sub_FFF6F42F) [Code_Near_Call]
; ============================================================================

sub_FFF4A61D:
  ; XREF IN: 0xFFF6F441(Code_Near_Call)
  FFF4A61D  FB42B40C0000      mov.l   #byte_CB4, r4  ; XREF OUT: 0x00000CB4:byte_CB4
  FFF4A623  B049              movu.b  1[r4], r1
  FFF4A625  02                rts
