; ============================================================================
; Function: sub_FFF5E2BC
; Address:  0xFFF5E2BC - 0xFFF5E2C9 (size=13 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF5E384 (sub_FFF5E2CC) [Code_Near_Call]
;   <- 0xFFF5E5A2 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E5DD (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E60C (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E656 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E686 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E6B6 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E6F0 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E726 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E757 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E94F (sub_FFF5E93F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF61315 (sub_FFF61315) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; ============================================================================

sub_FFF5E2BC:
  ; XREF IN: 0xFFF5E384(Code_Near_Call), 0xFFF5E5A2(Code_Near_Call), 0xFFF5E5DD(Code_Near_Call), 0xFFF5E60C(Code_Near_Call), 0xFFF5E656(Code_Near_Call), 0xFFF5E686(Code_Near_Call), 0xFFF5E6B6(Code_Near_Call), 0xFFF5E6F0(Code_Near_Call), ... (+3)
  FFF5E2BC  EF23              mov.l   r2, r3
  FFF5E2BE  6602              mov.l   #0, r2
  FFF5E2C0  395530            bsr.w   sub_FFF61315  ; XREF OUT: 0xFFF61315:sub_FFF61315
  FFF5E2C3  754244            mov.l   #44h, r2 ; 'D'
  FFF5E2C6  3898EC            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
