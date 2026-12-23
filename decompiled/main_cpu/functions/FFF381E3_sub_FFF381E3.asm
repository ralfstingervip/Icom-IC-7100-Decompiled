; ============================================================================
; Function: sub_FFF381E3
; Address:  0xFFF381E3 - 0xFFF381E9 (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38223 (sub_FFF38221) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4B9CE (sub_FFF4B9CE) [Code_Near_Jump]
; ============================================================================

sub_FFF381E3:
  ; XREF IN: 0xFFF38223(Code_Near_Call), 0xFFF80328(Data_Offset)
  FFF381E3  5B11              movu.b  r1, r1
  FFF381E5  04E93701          bra.a   sub_FFF4B9CE  ; XREF OUT: 0xFFF4B9CE:sub_FFF4B9CE
