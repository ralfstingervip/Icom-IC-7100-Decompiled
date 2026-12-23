; ============================================================================
; Function: sub_FFF2874B
; Address:  0xFFF2874B - 0xFFF28759 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C001 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF2874B:
  ; XREF IN: 0xFFF1C001(Code_Near_Call)
  FFF2874B  FB1205AF0000      mov.l   #byte_AF05, r1  ; XREF OUT: 0x0000AF05:byte_AF05
  FFF28751  754314            mov.l   #14h, r3
  FFF28754  6602              mov.l   #0, r2
  FFF28756  7F88              sstr.b
  FFF28758  02                rts
