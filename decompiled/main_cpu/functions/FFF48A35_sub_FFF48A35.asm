; ============================================================================
; Function: sub_FFF48A35
; Address:  0xFFF48A35 - 0xFFF48A3E (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF54BFB (sub_FFF54BD1) [Code_Near_Call]
; ============================================================================

sub_FFF48A35:
  ; XREF IN: 0xFFF54BFB(Code_Near_Call)
  FFF48A35  FB42A00B0000      mov.l   #byte_BA0, r4  ; XREF OUT: 0x00000BA0:byte_BA0
  FFF48A3B  5841              movu.b  [r4], r1
  FFF48A3D  02                rts
