; ============================================================================
; Function: sub_FFF3B0D7
; Address:  0xFFF3B0D7 - 0xFFF3B0E1 (size=10 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF3B1FA (sub_FFF3B1F6) [Code_Near_Jump]
;   <- 0xFFF3B962 (sub_FFF3B93D) [Code_Near_Jump]
;   <- 0xFFF3B969 (sub_FFF3B965) [Code_Near_Jump]
;   <- 0xFFF3B992 (sub_FFF3B96C) [Code_Near_Jump]
;   <- 0xFFF3B9AB (sub_FFF3B995) [Code_Near_Jump]
;   <- 0xFFF3BA67 (sub_FFF3BA63) [Code_Near_Jump]
;   <- 0xFFF3BA84 (sub_FFF3BA6A) [Code_Near_Jump]
;   <- 0xFFF3BA95 (sub_FFF3BA87) [Code_Near_Jump]
;   <- 0xFFF3BAA2 (sub_FFF3BA98) [Code_Near_Jump]
;   <- 0xFFF3BD1A (sub_FFF3BD16) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B0D7:
  ; XREF IN: 0xFFF3B1FA(Code_Near_Jump), 0xFFF3B962(Code_Near_Jump), 0xFFF3B969(Code_Near_Jump), 0xFFF3B992(Code_Near_Jump), 0xFFF3B9AB(Code_Near_Jump), 0xFFF3BA67(Code_Near_Jump), 0xFFF3BA84(Code_Near_Jump), 0xFFF3BA95(Code_Near_Jump), ... (+58)
  FFF3B0D7  6601              mov.l   #0, r1
  FFF3B0D9  05D407FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B0DD  040843FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
