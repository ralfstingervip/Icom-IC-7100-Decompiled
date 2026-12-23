; ============================================================================
; Function: sub_FFF1A5C4
; Address:  0xFFF1A5C4 - 0xFFF1A5D0 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1A6E1 (sub_FFF1A6AC) [Code_Near_Call]
; ============================================================================

sub_FFF1A5C4:
  ; XREF IN: 0xFFF1A6E1(Code_Near_Call)
  FFF1A5C4  FB4270AFF8FF      mov.l   #unk_FFF8AF70, r4  ; XREF OUT: 0xFFF8AF70:unk_FFF8AF70
  FFF1A5CA  5B11              movu.b  r1, r1
  FFF1A5CC  FED141            movu.w  [r1, r4], r1
  FFF1A5CF  02                rts
