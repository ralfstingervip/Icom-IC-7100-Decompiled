; ============================================================================
; Function: sub_FFF5C0C6
; Address:  0xFFF5C0C6 - 0xFFF5C0D7 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5C3EE (sub_FFF5C3BF) [Code_Near_Call]
; ============================================================================

sub_FFF5C0C6:
  ; XREF IN: 0xFFF5C3EE(Code_Near_Call)
  FFF5C0C6  FDA225            shar    #2, r2, r5
  FFF5C0C9  4B51              add     r5, r1
  FFF5C0CB  5811              movu.b  [r1], r1
  FFF5C0CD  6432              and     #3, r2
  FFF5C0CF  6C12              shll    #1, r2
  FFF5C0D1  FD6121            shar    r2, r1
  FFF5C0D4  6431              and     #3, r1
  FFF5C0D6  02                rts
