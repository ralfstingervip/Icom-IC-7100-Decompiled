; ============================================================================
; Function: sub_FFF17B3D
; Address:  0xFFF17B3D - 0xFFF17B50 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2352D (sub_FFF2351D) [Code_Near_Call]
; ============================================================================

sub_FFF17B3D:
  ; XREF IN: 0xFFF2352D(Code_Near_Call)
  FFF17B3D  FB32FAC30000      mov.l   #byte_C3FA, r3  ; XREF OUT: 0x0000C3FA:byte_C3FA
  FFF17B43  5C34              movu.w  [r3], r4
  FFF17B45  6014              sub     #1, r4
  FFF17B47  5F45              movu.w  r4, r5
  FFF17B49  FD744501          max     #1, r5
  FFF17B4D  D335              mov.w   r5, [r3]
  FFF17B4F  02                rts
