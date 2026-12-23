; ============================================================================
; Function: sub_FFF2C73D
; Address:  0xFFF2C73D - 0xFFF2C74A (size=13 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2E663 (sub_FFF2E657) [Code_Near_Jump]
;   <- 0xFFF34680 (sub_FFF3467C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2C70E (sub_FFF2C70E) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF2C73D:
  ; XREF IN: 0xFFF2E663(Code_Near_Jump), 0xFFF34680(Code_Near_Call)
  FFF2C73D  FB127CAF0000      mov.l   #byte_AF7C, r1  ; XREF OUT: 0x0000AF7C:byte_AF7C
  FFF2C743  39CBFF            bsr.w   sub_FFF2C70E  ; XREF OUT: 0xFFF2C70E:sub_FFF2C70E
  FFF2C746  0429F800          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
