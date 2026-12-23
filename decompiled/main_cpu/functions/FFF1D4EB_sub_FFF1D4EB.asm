; ============================================================================
; Function: sub_FFF1D4EB
; Address:  0xFFF1D4EB - 0xFFF1D501 (size=22 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0C44C (sub_FFF0C3B9) [Code_Near_Call]
;   <- 0xFFF0DE92 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF1B841 (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1C721 (sub_FFF1C721) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF1D4EB:
  ; XREF IN: 0xFFF0C44C(Code_Near_Call), 0xFFF0DE92(Code_Near_Call), 0xFFF1B841(Code_Near_Call), 0xFFF1C721(Code_Near_Call)
  FFF1D4EB  6605              mov.l   #0, r5
  FFF1D4ED  7351F0FB01        add     #1FBF0h, r5, r1
  FFF1D4F2  FB22A8B4F9FF      mov.l   #off_FFF9B4A8, r2  ; XREF OUT: 0xFFF9B4A8:off_FFF9B4A8
  FFF1D4F8  4351              sub     r5, r1
  FFF1D4FA  754310            mov.l   #10h, r3
  FFF1D4FD  0450A0FF          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
