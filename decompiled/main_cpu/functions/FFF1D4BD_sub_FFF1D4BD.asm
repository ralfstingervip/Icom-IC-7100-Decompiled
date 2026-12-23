; ============================================================================
; Function: sub_FFF1D4BD
; Address:  0xFFF1D4BD - 0xFFF1D4D3 (size=22 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0D64C (sub_FFF0D598) [Code_Near_Call]
;   <- 0xFFF1C736 (sub_FFF1C721) [Code_Near_Jump]
;   <- 0xFFF1C74B (sub_FFF1C739) [Code_Near_Jump]
;   <- 0xFFF1C759 (sub_FFF1C74E) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF1D4BD:
  ; XREF IN: 0xFFF0D64C(Code_Near_Call), 0xFFF1C736(Code_Near_Jump), 0xFFF1C74B(Code_Near_Jump), 0xFFF1C759(Code_Near_Jump)
  FFF1D4BD  6605              mov.l   #0, r5
  FFF1D4BF  7351F0FB01        add     #1FBF0h, r5, r1
  FFF1D4C4  FB2298B4F9FF      mov.l   #unk_FFF9B498, r2  ; XREF OUT: 0xFFF9B498:unk_FFF9B498
  FFF1D4CA  4351              sub     r5, r1
  FFF1D4CC  754310            mov.l   #10h, r3
  FFF1D4CF  047EA0FF          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
