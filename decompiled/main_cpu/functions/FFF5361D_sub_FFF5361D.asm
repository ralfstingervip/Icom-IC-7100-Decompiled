; ============================================================================
; Function: sub_FFF5361D
; Address:  0xFFF5361D - 0xFFF53630 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BBEF (sub_FFF2B8AD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5409D (sub_FFF5409D) [Code_Near_Call]
;   -> 0xFFF54024 (sub_FFF54024) [Code_Near_Call]
;   -> 0xFFF53FC6 (sub_FFF53FC6) [Code_Near_Jump]
; ============================================================================

sub_FFF5361D:
  ; XREF IN: 0xFFF2BBEF(Code_Near_Call)
  FFF5361D  5B11              movu.b  r1, r1
  FFF5361F  397E0A            bsr.w   sub_FFF5409D  ; XREF OUT: 0xFFF5409D:sub_FFF5409D
  FFF53622  EF12              mov.l   r1, r2
  FFF53624  FB12C0F10000      mov.l   #byte_F1C0, r1  ; XREF OUT: 0x0000F1C0:byte_F1C0
  FFF5362A  39FA09            bsr.w   sub_FFF54024  ; XREF OUT: 0xFFF54024:sub_FFF54024
  FFF5362D  389909            bra.w   sub_FFF53FC6  ; XREF OUT: 0xFFF53FC6:sub_FFF53FC6
