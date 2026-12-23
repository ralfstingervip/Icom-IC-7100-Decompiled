; ============================================================================
; Function: sub_FFF2AD77
; Address:  0xFFF2AD77 - 0xFFF2AD84 (size=13 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF21D20 (sub_FFF21C64) [Code_Near_Call]
;   <- 0xFFF225E0 (sub_FFF223EC) [Code_Near_Call]
;   <- 0xFFF3A6F3 (sub_FFF3A690) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Jump]
; ============================================================================

sub_FFF2AD77:
  ; XREF IN: 0xFFF21D20(Code_Near_Call), 0xFFF225E0(Code_Near_Call), 0xFFF3A6F3(Code_Near_Call)
  FFF2AD77  5B24              movu.b  r2, r4
  FFF2AD79  75436D            mov.l   #6Dh, r3 ; 'm'
  FFF2AD7C  6612              mov.l   #1, r2
  FFF2AD7E  5B11              movu.b  r1, r1
  FFF2AD80  04DEFEFE          bra.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
