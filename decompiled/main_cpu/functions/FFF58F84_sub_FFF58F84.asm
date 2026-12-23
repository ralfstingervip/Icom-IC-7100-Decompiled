; ============================================================================
; Function: sub_FFF58F84
; Address:  0xFFF58F84 - 0xFFF58F90 (size=12 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF51CC1 (sub_FFF51CB3) [Code_Near_Call]
;   <- 0xFFF5715D (sub_FFF57144) [Code_Near_Call]
; ============================================================================

sub_FFF58F84:
  ; XREF IN: 0xFFF51CC1(Code_Near_Call), 0xFFF5715D(Code_Near_Call)
  FFF58F84  FB42A1CE0000      mov.l   #byte_CEA1, r4  ; XREF OUT: 0x0000CEA1:byte_CEA1
  FFF58F8A  5B11              movu.b  r1, r1
  FFF58F8C  FED141            movu.w  [r1, r4], r1
  FFF58F8F  02                rts
