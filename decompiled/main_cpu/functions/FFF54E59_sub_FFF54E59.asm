; ============================================================================
; Function: sub_FFF54E59
; Address:  0xFFF54E59 - 0xFFF54E64 (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4B2C2 (sub_FFF4B2A8) [Code_Near_Call]
;   <- 0xFFF54E34 (sub_FFF54E2B) [Code_Near_Jump]
; ============================================================================

sub_FFF54E59:
  ; XREF IN: 0xFFF4B2C2(Code_Near_Call), 0xFFF54E34(Code_Near_Jump)
  FFF54E59  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF54E5F  EE417B02          mov.l   9ECh[r4], r1
  FFF54E63  02                rts
