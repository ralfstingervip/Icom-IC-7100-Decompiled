; ============================================================================
; Function: sub_FFF5CFE5
; Address:  0xFFF5CFE5 - 0xFFF5CFEE (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF68F17 (sub_FFF68E05) [Code_Near_Call]
; ============================================================================

sub_FFF5CFE5:
  ; XREF IN: 0xFFF68F17(Code_Near_Call)
  FFF5CFE5  FB428B160100      mov.l   #byte_1168B, r4  ; XREF OUT: 0x0001168B:byte_1168B
  FFF5CFEB  5841              movu.b  [r4], r1
  FFF5CFED  02                rts
