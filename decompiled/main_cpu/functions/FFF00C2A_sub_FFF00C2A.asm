; ============================================================================
; Function: sub_FFF00C2A
; Address:  0xFFF00C2A - 0xFFF00C43 (size=25 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0071B (sub_FFF006F9) [Code_Near_Call]
;   <- 0xFFF00733 (sub_FFF006F9) [Code_Near_Call]
;   <- 0xFFF007E9 (sub_FFF007C9) [Code_Near_Call]
;   <- 0xFFF00CB2 (app_reset) [Code_Near_Call]
;   <- 0xFFF00D6A (sub_FFF00D4A) [Code_Near_Call]
; ============================================================================

sub_FFF00C2A:
  ; XREF IN: 0xFFF0071B(Code_Near_Call), 0xFFF00733(Code_Near_Call), 0xFFF007E9(Code_Near_Call), 0xFFF00CB2(Code_Near_Call), 0xFFF00D6A(Code_Near_Call)
  FFF00C2A  6E67              pushm   r6-r7
  FFF00C2C  EF27              mov.l   r2, r7
  FFF00C2E  EF16              mov.l   r1, r6
  FFF00C30  F91902FFFF        mov.w   #-1, 4[r1]
  FFF00C35  EF21              mov.l   r2, r1
  FFF00C37  5B33              movu.b  r3, r3
  FFF00C39  FB26FF            mov.l   #-1, r2
  FFF00C3C  7F88              sstr.b
  FFF00C3E  E367              mov.l   r7, [r6]
  FFF00C40  3F6702            rtsd    #8, r6-r7
