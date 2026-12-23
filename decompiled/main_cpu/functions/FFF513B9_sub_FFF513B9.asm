; ============================================================================
; Function: sub_FFF513B9
; Address:  0xFFF513B9 - 0xFFF513C1 (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF50F78 (sub_FFF37B36) [Code_Near_Call]
;   <- 0xFFF510FE (sub_FFF510FC) [Code_Near_Call]
; ============================================================================

sub_FFF513B9:
  ; XREF IN: 0xFFF50F78(Code_Near_Call), 0xFFF510FE(Code_Near_Call)
  FFF513B9  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF513BF  B959              movu.w  0Ah[r5], r1
