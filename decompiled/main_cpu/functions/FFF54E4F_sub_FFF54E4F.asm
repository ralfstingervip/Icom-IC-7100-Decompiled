; ============================================================================
; Function: sub_FFF54E4F
; Address:  0xFFF54E4F - 0xFFF54E59 (size=10 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4ADC0 (sub_FFF4ADB8) [Code_Near_Call]
;   <- 0xFFF4F56B (sub_FFF4F55D) [Code_Near_Call]
;   <- 0xFFF54DF7 (sub_FFF54DEE) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF5C34E (sub_FFF5C34E) [Code_Near_Jump]
; ============================================================================

sub_FFF54E4F:
  ; XREF IN: 0xFFF4ADC0(Code_Near_Call), 0xFFF4F56B(Code_Near_Call), 0xFFF54DF7(Code_Near_Jump)
  FFF54E4F  FB227FD10000      mov.l   #byte_D17F, r2  ; XREF OUT: 0x0000D17F:byte_D17F
  FFF54E55  04F97400          bra.a   sub_FFF5C34E  ; XREF OUT: 0xFFF5C34E:sub_FFF5C34E
