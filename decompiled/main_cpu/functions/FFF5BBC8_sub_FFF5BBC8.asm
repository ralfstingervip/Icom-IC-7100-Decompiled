; ============================================================================
; Function: sub_FFF5BBC8
; Address:  0xFFF5BBC8 - 0xFFF5BBD1 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF30E36 (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF55D2C (sub_FFF55D2C) [Code_Near_Call]
; ============================================================================

sub_FFF5BBC8:
  ; XREF IN: 0xFFF30E36(Code_Near_Call), 0xFFF55D2C(Code_Near_Call)
  FFF5BBC8  FB421EFF0000      mov.l   #byte_FF1E, r4  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5BBCE  B349              movu.b  0Dh[r4], r1
  FFF5BBD0  02                rts
