; ============================================================================
; Function: sub_FFF510EB
; Address:  0xFFF510EB - 0xFFF510FC (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51101 (sub_FFF510FC) [Code_Near_Call]
; ============================================================================

sub_FFF510EB:
  ; XREF IN: 0xFFF51101(Code_Near_Call)
  FFF510EB  5B11              movu.b  r1, r1
  FFF510ED  FB525AD3F8FF      mov.l   #unk_FFF8D35A, r5  ; XREF OUT: 0xFFF8D35A:unk_FFF8D35A
  FFF510F3  6C11              shll    #1, r1
  FFF510F5  4B15              add     r1, r5
  FFF510F7  5C51              movu.w  [r5], r1
  FFF510F9  6571              or      #7, r1
  FFF510FB  02                rts
