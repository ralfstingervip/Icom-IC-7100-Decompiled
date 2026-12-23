; ============================================================================
; Function: sub_FFF0156D
; Address:  0xFFF0156D - 0xFFF01586 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0111A (sub_FFF010DA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00602 (sub_FFF00602) [Code_Near_Jump]
; ============================================================================

sub_FFF0156D:
  ; XREF IN: 0xFFF0111A(Code_Near_Call)
  FFF0156D  FB42DF350100      mov.l   #byte_135DF, r4  ; XREF OUT: 0x000135DF:byte_135DF
  FFF01573  5B11              movu.b  r1, r1
  FFF01575  4B14              add     r1, r4
  FFF01577  5845              movu.b  [r4], r5
  FFF01579  EF21              mov.l   r2, r1
  FFF0157B  6015              sub     #1, r5
  FFF0157D  C345              mov.b   r5, [r4]
  FFF0157F  F82600            mov.l   #0, [r2]
  FFF01582  0480F0FF          bra.a   sub_FFF00602  ; XREF OUT: 0xFFF00602:sub_FFF00602
