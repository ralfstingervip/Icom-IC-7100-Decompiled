; ============================================================================
; Function: sub_FFF4C65B
; Address:  0xFFF4C65B - 0xFFF4C660 (size=5 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BBD5 (sub_FFF2B8AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4C771 (sub_FFF4C771) [Code_Near_Jump]
; ============================================================================

sub_FFF4C65B:
  ; XREF IN: 0xFFF2BBD5(Code_Near_Call)
  FFF4C65B  5F11              movu.w  r1, r1
  FFF4C65D  381401            bra.w   sub_FFF4C771  ; XREF OUT: 0xFFF4C771:sub_FFF4C771
