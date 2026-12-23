; ============================================================================
; Function: sub_FFF4D14F
; Address:  0xFFF4D14F - 0xFFF4D153 (size=4 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF343E4 (sub_FFF343B0) [Code_Near_Call]
;   <- 0xFFF3B75C (sub_FFF3B75A) [Code_Near_Call]
;   <- 0xFFF3C87B (sub_FFF3C86D) [Code_Near_Call]
;   <- 0xFFF3C894 (sub_FFF3C890) [Code_Near_Call]
;   <- 0xFFF3C93D (sub_FFF3C939) [Code_Near_Call]
;   <- 0xFFF4CDA7 (sub_FFF4CD86) [Code_Near_Call]
;   <- 0xFFF4CE54 (sub_FFF4CE38) [Code_Near_Call]
;   <- 0xFFF4CF49 (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4CF84 (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4CFA7 (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4D601 (sub_FFF4D5EF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF573DD (sub_FFF573DD) [Code_Near_Jump]
; ============================================================================

sub_FFF4D14F:
  ; XREF IN: 0xFFF343E4(Code_Near_Call), 0xFFF3B75C(Code_Near_Call), 0xFFF3C87B(Code_Near_Call), 0xFFF3C894(Code_Near_Call), 0xFFF3C93D(Code_Near_Call), 0xFFF4CDA7(Code_Near_Call), 0xFFF4CE54(Code_Near_Call), 0xFFF4CF49(Code_Near_Call), ... (+3)
  FFF4D14F  048EA200          bra.a   sub_FFF573DD  ; XREF OUT: 0xFFF573DD:sub_FFF573DD
