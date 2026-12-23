; ============================================================================
; Function: sub_FFF4D196
; Address:  0xFFF4D196 - 0xFFF4D1A2 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4C7CD (sub_FFF4C771) [Code_Near_Call]
;   <- 0xFFF4C918 (sub_FFF4C909) [Code_Near_Call]
;   <- 0xFFF4D0A4 (sub_FFF4D0A0) [Code_Near_Call]
; ============================================================================

sub_FFF4D196:
  ; XREF IN: 0xFFF4C7CD(Code_Near_Call), 0xFFF4C918(Code_Near_Call), 0xFFF4D0A4(Code_Near_Call)
  FFF4D196  FB42A0120000      mov.l   #byte_12A0, r4  ; XREF OUT: 0x000012A0:byte_12A0
  FFF4D19C  5B11              movu.b  r1, r1
  FFF4D19E  FED141            movu.w  [r1, r4], r1
  FFF4D1A1  02                rts
