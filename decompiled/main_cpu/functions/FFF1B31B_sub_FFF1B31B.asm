; ============================================================================
; Function: sub_FFF1B31B
; Address:  0xFFF1B31B - 0xFFF1B32C (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF57BF7 (sub_FFF57BF7) [Code_Near_Call]
;   <- 0xFFF57C08 (sub_FFF57C08) [Code_Near_Call]
; ============================================================================

sub_FFF1B31B:
  ; XREF IN: 0xFFF57BF7(Code_Near_Call), 0xFFF57C08(Code_Near_Call)
  FFF1B31B  FDA225            shar    #2, r2, r5
  FFF1B31E  4B51              add     r5, r1
  FFF1B320  5811              movu.b  [r1], r1
  FFF1B322  6432              and     #3, r2
  FFF1B324  6C12              shll    #1, r2
  FFF1B326  FD6121            shar    r2, r1
  FFF1B329  6431              and     #3, r1
  FFF1B32B  02                rts
