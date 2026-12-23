; ============================================================================
; Function: sub_FFF4B9F6
; Address:  0xFFF4B9F6 - 0xFFF4B9FF (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF382CE (sub_FFF382CC) [Code_Near_Jump]
;   <- 0xFFF4B69A (sub_FFF37ADE) [Code_Near_Call]
;   <- 0xFFF4B6A2 (sub_FFF37ADE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4B8C0 (sub_FFF4B8C0) [Code_Near_Jump]
; ============================================================================

sub_FFF4B9F6:
  ; XREF IN: 0xFFF382CE(Code_Near_Jump), 0xFFF4B69A(Code_Near_Call), 0xFFF4B6A2(Code_Near_Call)
  FFF4B9F6  EF12              mov.l   r1, r2
  FFF4B9F8  6611              mov.l   #1, r1
  FFF4B9FA  5B22              movu.b  r2, r2
  FFF4B9FC  38C4FE            bra.w   sub_FFF4B8C0  ; XREF OUT: 0xFFF4B8C0:sub_FFF4B8C0
