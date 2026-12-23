; ============================================================================
; Function: sub_FFF54E45
; Address:  0xFFF54E45 - 0xFFF54E4F (size=10 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4AD7C (sub_FFF4AD74) [Code_Near_Call]
;   <- 0xFFF4F535 (sub_FFF4F527) [Code_Near_Call]
;   <- 0xFFF54DEC (sub_FFF54DE3) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF5C2E7 (sub_FFF5C2E7) [Code_Near_Jump]
; ============================================================================

sub_FFF54E45:
  ; XREF IN: 0xFFF4AD7C(Code_Near_Call), 0xFFF4F535(Code_Near_Call), 0xFFF54DEC(Code_Near_Jump)
  FFF54E45  FB227BD10000      mov.l   #byte_D17B, r2  ; XREF OUT: 0x0000D17B:byte_D17B
  FFF54E4B  049C7400          bra.a   sub_FFF5C2E7  ; XREF OUT: 0xFFF5C2E7:sub_FFF5C2E7
