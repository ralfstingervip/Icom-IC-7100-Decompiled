; ============================================================================
; Function: sub_FFF79E25
; Address:  0xFFF79E25 - 0xFFF79E2E (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF659E5 (sub_FFF659E5) [Code_Near_Jump]
; ============================================================================

sub_FFF79E25:
  ; XREF IN: 0xFFF659E5(Code_Near_Jump)
  FFF79E25  FB42F42B0000      mov.l   #byte_2BF4, r4  ; XREF OUT: 0x00002BF4:byte_2BF4
  FFF79E2B  B049              movu.b  1[r4], r1
  FFF79E2D  02                rts
