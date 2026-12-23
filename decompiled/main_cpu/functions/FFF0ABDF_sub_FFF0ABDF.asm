; ============================================================================
; Function: sub_FFF0ABDF
; Address:  0xFFF0ABDF - 0xFFF0ABEF (size=16 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF0AE9B (sub_FFF0AE55) [Code_Near_Jump]
;   <- 0xFFF0AECB (sub_FFF0AEC3) [Code_Near_Jump]
;   <- 0xFFF0AED6 (sub_FFF0AECE) [Code_Near_Jump]
;   <- 0xFFF0AEE1 (sub_FFF0AED9) [Code_Near_Jump]
;   <- 0xFFF0AEF9 (sub_FFF0AEE4) [Code_Near_Jump]
;   <- 0xFFF0AF20 (sub_FFF0AEFC) [Code_Near_Jump]
;   <- 0xFFF0AF2B (sub_FFF0AF23) [Code_Near_Jump]
;   <- 0xFFF0AF36 (sub_FFF0AF2E) [Code_Near_Jump]
;   <- 0xFFF0AF41 (sub_FFF0AF39) [Code_Near_Jump]
;   <- 0xFFF0AF54 (sub_FFF0AF44) [Code_Near_Jump]
;   <- 0xFFF0AFBF (sub_FFF0AF57) [Code_Near_Jump]
;   <- 0xFFF0AFF8 (sub_FFF0AFC2) [Code_Near_Jump]
;   <- 0xFFF0B2C5 (sub_FFF0B29E) [Code_Near_Call]
;   <- 0xFFF0B45F (sub_FFF0B3EB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
; ============================================================================

sub_FFF0ABDF:
  ; XREF IN: 0xFFF0AE9B(Code_Near_Jump), 0xFFF0AECB(Code_Near_Jump), 0xFFF0AED6(Code_Near_Jump), 0xFFF0AEE1(Code_Near_Jump), 0xFFF0AEF9(Code_Near_Jump), 0xFFF0AF20(Code_Near_Jump), 0xFFF0AF2B(Code_Near_Jump), 0xFFF0AF36(Code_Near_Jump), ... (+6)
  FFF0ABDF  7EA6              push.l  r6
  FFF0ABE1  EF16              mov.l   r1, r6
  FFF0ABE3  5B22              movu.b  r2, r2
  FFF0ABE5  05FDFD00          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF0ABE9  716102            add     #2, r6, r1
  FFF0ABEC  3F6601            rtsd    #4, r6-r6
