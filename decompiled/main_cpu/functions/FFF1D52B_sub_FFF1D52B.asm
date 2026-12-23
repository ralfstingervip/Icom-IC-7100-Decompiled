; ============================================================================
; Function: sub_FFF1D52B
; Address:  0xFFF1D52B - 0xFFF1D541 (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0C450 (sub_FFF0C3B9) [Code_Near_Call]
;   <- 0xFFF0DEA2 (sub_FFF0C94B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF1D52B:
  ; XREF IN: 0xFFF0C450(Code_Near_Call), 0xFFF0DEA2(Code_Near_Call)
  FFF1D52B  6605              mov.l   #0, r5
  FFF1D52D  735190E301        add     #1E390h, r5, r1
  FFF1D532  FB22A8B4F9FF      mov.l   #off_FFF9B4A8, r2  ; XREF OUT: 0xFFF9B4A8:off_FFF9B4A8
  FFF1D538  4351              sub     r5, r1
  FFF1D53A  754310            mov.l   #10h, r3
  FFF1D53D  0410A0FF          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
