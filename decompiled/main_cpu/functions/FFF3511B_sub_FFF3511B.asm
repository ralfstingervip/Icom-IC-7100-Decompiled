; ============================================================================
; Function: sub_FFF3511B
; Address:  0xFFF3511B - 0xFFF35127 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F367 (sub_FFF6F367) [Code_Near_Call]
; ============================================================================

sub_FFF3511B:
  ; XREF IN: 0xFFF6F367(Code_Near_Call)
  FFF3511B  FB42C4B10000      mov.l   #byte_B1C4, r4  ; XREF OUT: 0x0000B1C4:byte_B1C4
  FFF35121  F84400            mov.b   #0, [r4]
  FFF35124  B049              movu.b  1[r4], r1
  FFF35126  02                rts
