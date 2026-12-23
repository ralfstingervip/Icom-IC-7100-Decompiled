; ============================================================================
; Function: sub_FFF0589B
; Address:  0xFFF0589B - 0xFFF0589D (size=2 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF05B87 (sub_FFF05B87) [Code_Near_Call]
;   <- 0xFFF07C14 (sub_FFF07C12) [Code_Near_Call]
;   <- 0xFFF07C8A (sub_FFF07C70) [Code_Near_Call]
;   <- 0xFFF09A3F (sub_FFF099E7) [Code_Near_Call]
;   <- 0xFFF0A026 (sub_FFF0A010) [Code_Near_Call]
;   <- 0xFFF21AD2 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF41B8F (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF43630 (sub_FFF4361A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF05884 (sub_FFF05884) [Code_Near_Jump]
; ============================================================================

sub_FFF0589B:
  ; XREF IN: 0xFFF05B87(Code_Near_Call), 0xFFF07C14(Code_Near_Call), 0xFFF07C8A(Code_Near_Call), 0xFFF09A3F(Code_Near_Call), 0xFFF0A026(Code_Near_Call), 0xFFF21AD2(Code_Near_Call), 0xFFF41B8F(Code_Near_Call), 0xFFF43630(Code_Near_Call)
  FFF0589B  2EE9              bra.b   sub_FFF05884  ; XREF OUT: 0xFFF05884:sub_FFF05884
