; ============================================================================
; Function: sub_FFF5E91A
; Address:  0xFFF5E91A - 0xFFF5E93F (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F771 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5DB71 (sub_FFF5DB71) [Code_Near_Call]
;   -> 0xFFF5E522 (sub_FFF5E522) [Code_Near_Call]
;   -> 0xFFF5DB77 (sub_FFF5DB77) [Code_Near_Call]
; ============================================================================

sub_FFF5E91A:
  ; XREF IN: 0xFFF5F771(Code_Near_Call)
  FFF5E91A  7EA6              push.l  r6
  FFF5E91C  6040              sub     #4, sp
  FFF5E91E  EF16              mov.l   r1, r6
  FFF5E920  3951F2            bsr.w   sub_FFF5DB71  ; XREF OUT: 0xFFF5DB71:sub_FFF5DB71
  FFF5E923  FB5207CEF9FF      mov.l   #(aNenwsesw+8), r5; ""  ; XREF OUT: 0xFFF9CE07
  FFF5E929  5B66              movu.b  r6, r6
  FFF5E92B  FEC652            movu.b  [r6, r5], r2
  FFF5E92E  EF01              mov.l   sp, r1
  FFF5E930  6603              mov.l   #0, r3
  FFF5E932  39F0FB            bsr.w   sub_FFF5E522  ; XREF OUT: 0xFFF5E522:sub_FFF5E522
  FFF5E935  EF16              mov.l   r1, r6
  FFF5E937  3940F2            bsr.w   sub_FFF5DB77  ; XREF OUT: 0xFFF5DB77:sub_FFF5DB77
  FFF5E93A  EF61              mov.l   r6, r1
  FFF5E93C  3F6602            rtsd    #8, r6-r6
