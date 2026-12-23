; ============================================================================
; Function: sub_FFF1AE9E
; Address:  0xFFF1AE9E - 0xFFF1AEA6 (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0C664 (sub_FFF0C816) [Code_Near_Call]
;   <- 0xFFF0D17A (sub_FFF0D0C7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AE8B (sub_FFF1AE8B) [Code_Near_Call]
; ============================================================================

sub_FFF1AE9E:
  ; XREF IN: 0xFFF0C664(Code_Near_Call), 0xFFF0D17A(Code_Near_Call)
  FFF1AE9E  39EDFF            bsr.w   sub_FFF1AE8B  ; XREF OUT: 0xFFF1AE8B:sub_FFF1AE8B
  FFF1AEA1  7E11              neg     r1
  FFF1AEA3  5B11              movu.b  r1, r1
  FFF1AEA5  02                rts
