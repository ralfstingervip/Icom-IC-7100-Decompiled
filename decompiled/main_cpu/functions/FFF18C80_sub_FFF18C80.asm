; ============================================================================
; Function: sub_FFF18C80
; Address:  0xFFF18C80 - 0xFFF18C84 (size=4 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF18E26 (sub_FFF18D60) [Code_Near_Call]
;   <- 0xFFF36A55 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36AAE (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36BA6 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A328 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A3B6 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A4DE (sub_FFF3A24B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF125CA (sub_FFF125CA) [Code_Near_Jump]
; ============================================================================

sub_FFF18C80:
  ; XREF IN: 0xFFF18E26(Code_Near_Call), 0xFFF36A55(Code_Near_Call), 0xFFF36AAE(Code_Near_Call), 0xFFF36BA6(Code_Near_Call), 0xFFF3A328(Code_Near_Call), 0xFFF3A3B6(Code_Near_Call), 0xFFF3A4DE(Code_Near_Call)
  FFF18C80  044A99FF          bra.a   sub_FFF125CA  ; XREF OUT: 0xFFF125CA:sub_FFF125CA
