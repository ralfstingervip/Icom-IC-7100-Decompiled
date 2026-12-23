; ============================================================================
; Function: sub_FFF1A563
; Address:  0xFFF1A563 - 0xFFF1A56F (size=12 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF08BFF (sub_FFF08BBB) [Code_Near_Call]
;   <- 0xFFF102A7 (sub_FFF10269) [Code_Near_Call]
; ============================================================================

sub_FFF1A563:
  ; XREF IN: 0xFFF08BFF(Code_Near_Call), 0xFFF102A7(Code_Near_Call)
  FFF1A563  FB42ECAFF9FF      mov.l   #unk_FFF9AFEC, r4  ; XREF OUT: 0xFFF9AFEC:unk_FFF9AFEC
  FFF1A569  5B11              movu.b  r1, r1
  FFF1A56B  FEC141            movu.b  [r1, r4], r1
  FFF1A56E  02                rts
