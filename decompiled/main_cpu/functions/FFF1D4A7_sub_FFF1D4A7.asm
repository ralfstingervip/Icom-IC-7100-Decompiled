; ============================================================================
; Function: sub_FFF1D4A7
; Address:  0xFFF1D4A7 - 0xFFF1D4BD (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B852 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF1D4A7:
  ; XREF IN: 0xFFF1B852(Code_Near_Call)
  FFF1D4A7  6605              mov.l   #0, r5
  FFF1D4A9  7351E0FF01        add     #1FFE0h, r5, r1
  FFF1D4AE  FB2288B4F9FF      mov.l   #unk_FFF9B488, r2  ; XREF OUT: 0xFFF9B488:unk_FFF9B488
  FFF1D4B4  4351              sub     r5, r1
  FFF1D4B6  754310            mov.l   #10h, r3
  FFF1D4B9  0494A0FF          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
