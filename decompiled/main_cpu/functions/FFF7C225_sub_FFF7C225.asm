; ============================================================================
; Function: sub_FFF7C225
; Address:  0xFFF7C225 - 0xFFF7C236 (size=17 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF7C2DA (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C2E4 (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C2ED (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C2F6 (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C31E (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C327 (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C331 (sub_FFF7C2BD) [Code_Near_Call]
;   <- 0xFFF7C36B (sub_FFF7C2BD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7CB76 (sub_FFF7CB76) [Code_Near_Call]
; ============================================================================

sub_FFF7C225:
  ; XREF IN: 0xFFF7C2DA(Code_Near_Call), 0xFFF7C2E4(Code_Near_Call), 0xFFF7C2ED(Code_Near_Call), 0xFFF7C2F6(Code_Near_Call), 0xFFF7C31E(Code_Near_Call), 0xFFF7C327(Code_Near_Call), 0xFFF7C331(Code_Near_Call), 0xFFF7C36B(Code_Near_Call)
  FFF7C225  FDBF15            shar    #1Fh, r1, r5
  FFF7C228  EF23              mov.l   r2, r3
  FFF7C22A  FDBF24            shar    #1Fh, r2, r4
  FFF7C22D  EF52              mov.l   r5, r2
  FFF7C22F  05470900          bsr.a   sub_FFF7CB76  ; XREF OUT: 0xFFF7CB76:sub_FFF7CB76
  FFF7C233  EF21              mov.l   r2, r1
  FFF7C235  02                rts
