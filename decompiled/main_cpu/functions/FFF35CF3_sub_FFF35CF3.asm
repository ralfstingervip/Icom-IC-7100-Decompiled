; ============================================================================
; Function: sub_FFF35CF3
; Address:  0xFFF35CF3 - 0xFFF35CF7 (size=4 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF1CCA3 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF1CD04 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF5A22E (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A3A5 (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A4BC (sub_FFF5A4AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00623 (sub_FFF00623) [Code_Near_Jump]
; ============================================================================

sub_FFF35CF3:
  ; XREF IN: 0xFFF1CCA3(Code_Near_Call), 0xFFF1CD04(Code_Near_Call), 0xFFF5A22E(Code_Near_Call), 0xFFF5A3A5(Code_Near_Call), 0xFFF5A4BC(Code_Near_Call)
  FFF35CF3  0430A9FC          bra.a   sub_FFF00623  ; XREF OUT: 0xFFF00623:sub_FFF00623
