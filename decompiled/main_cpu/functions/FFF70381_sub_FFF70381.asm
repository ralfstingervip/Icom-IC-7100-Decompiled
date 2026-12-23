; ============================================================================
; Function: sub_FFF70381
; Address:  0xFFF70381 - 0xFFF7038A (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF70E79 (sub_FFF70E79) [Code_Near_Call]
; ============================================================================

sub_FFF70381:
  ; XREF IN: 0xFFF70E79(Code_Near_Call)
  FFF70381  FB42B02B0100      mov.l   #byte_12BB0, r4  ; XREF OUT: 0x00012BB0:byte_12BB0
  FFF70387  5841              movu.b  [r4], r1
  FFF70389  02                rts
