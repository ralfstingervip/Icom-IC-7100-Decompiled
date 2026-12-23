; ============================================================================
; Function: sub_FFF407ED
; Address:  0xFFF407ED - 0xFFF407F8 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40639 (sub_FFF40639) [Code_Near_Call]
; ============================================================================

sub_FFF407ED:
  ; XREF IN: 0xFFF40639(Code_Near_Call)
  FFF407ED  FB52340A0000      mov.l   #byte_A34, r5  ; XREF OUT: 0x00000A34:byte_A34
  FFF407F3  F9545500          mov.b   #0, 55h[r5]
  FFF407F7  02                rts
