; ============================================================================
; Function: sub_FFF54E2B
; Address:  0xFFF54E2B - 0xFFF54E36 (size=11 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF309FC (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF4AE12 (sub_FFF4AE0A) [Code_Near_Call]
;   <- 0xFFF65D9C (sub_FFF65D26) [Code_Near_Call]
;   <- 0xFFF6F39E (sub_FFF6F374) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4875B (sub_FFF4875B) [Code_Near_Jump]
;   -> 0xFFF54E59 (sub_FFF54E59) [Code_Near_Jump]
; ============================================================================

sub_FFF54E2B:
  ; XREF IN: 0xFFF309FC(Code_Near_Call), 0xFFF4AE12(Code_Near_Call), 0xFFF65D9C(Code_Near_Call), 0xFFF6F39E(Code_Near_Call)
  FFF54E2B  5B11              movu.b  r1, r1
  FFF54E2D  6101              cmp     #0, r1
  FFF54E2F  1D                bne.s   loc_FFF54E34  ; XREF OUT: 0xFFF54E34:loc_FFF54E34
  FFF54E30  042B39FF          bra.a   sub_FFF4875B  ; XREF OUT: 0xFFF4875B:sub_FFF4875B
loc_FFF54E34:
  ; XREF IN: 0xFFF54E2F(Code_Near_Jump)
  FFF54E34  2E25              bra.b   sub_FFF54E59  ; XREF OUT: 0xFFF54E59:sub_FFF54E59
