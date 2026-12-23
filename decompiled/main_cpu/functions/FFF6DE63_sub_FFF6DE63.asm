; ============================================================================
; Function: sub_FFF6DE63
; Address:  0xFFF6DE63 - 0xFFF6DE67 (size=4 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6D4F3 (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6E862 (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6F94C (sub_FFF6F81B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5F54E (sub_FFF5F54E) [Code_Near_Jump]
; ============================================================================

sub_FFF6DE63:
  ; XREF IN: 0xFFF6D4F3(Code_Near_Call), 0xFFF6E862(Code_Near_Call), 0xFFF6F94C(Code_Near_Call)
  FFF6DE63  04EB16FF          bra.a   sub_FFF5F54E  ; XREF OUT: 0xFFF5F54E:sub_FFF5F54E
