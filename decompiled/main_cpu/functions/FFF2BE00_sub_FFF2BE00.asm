; ============================================================================
; Function: sub_FFF2BE00
; Address:  0xFFF2BE00 - 0xFFF2BE08 (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2C267 (sub_FFF2C1F5) [Code_Near_Jump]
;   <- 0xFFF2C3F3 (sub_FFF2C2D2) [Code_Near_Call]
; ============================================================================

sub_FFF2BE00:
  ; XREF IN: 0xFFF2C267(Code_Near_Jump), 0xFFF2C3F3(Code_Near_Call)
  FFF2BE00  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF2BE06  5C51              movu.w  [r5], r1
