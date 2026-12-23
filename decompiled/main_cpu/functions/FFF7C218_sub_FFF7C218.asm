; ============================================================================
; Function: sub_FFF7C218
; Address:  0xFFF7C218 - 0xFFF7C225 (size=13 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF7C301 (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C306 (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C339 (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C343 (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C34D (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C3EE (sub_FFF7C385) [Code_Near_Call]
;   <- 0xFFF7C3FA (sub_FFF7C385) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7CB76 (sub_FFF7CB76) [Code_Near_Call]
; ============================================================================

sub_FFF7C218:
  ; XREF IN: 0xFFF7C301(Code_Near_Call), 0xFFF7C306(Code_Near_Call), 0xFFF7C339(Code_Near_Call), 0xFFF7C343(Code_Near_Call), 0xFFF7C34D(Code_Near_Call), 0xFFF7C3EE(Code_Near_Call), 0xFFF7C3FA(Code_Near_Call)
  FFF7C218  6604              mov.l   #0, r4
  FFF7C21A  EF23              mov.l   r2, r3
  FFF7C21C  EF42              mov.l   r4, r2
  FFF7C21E  05580900          bsr.a   sub_FFF7CB76  ; XREF OUT: 0xFFF7CB76:sub_FFF7CB76
  FFF7C222  EF21              mov.l   r2, r1
  FFF7C224  02                rts
