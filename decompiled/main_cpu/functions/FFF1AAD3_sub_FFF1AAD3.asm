; ============================================================================
; Function: sub_FFF1AAD3
; Address:  0xFFF1AAD3 - 0xFFF1AAE9 (size=22 bytes, chunks=1)
; Callers (24):
;   <- 0xFFF0732A (sub_FFF07324) [Code_Near_Call]
;   <- 0xFFF07394 (sub_FFF0738E) [Code_Near_Call]
;   <- 0xFFF073BA (sub_FFF073B4) [Code_Near_Call]
;   <- 0xFFF073F7 (sub_FFF073EA) [Code_Near_Call]
;   <- 0xFFF0741C (sub_FFF07414) [Code_Near_Call]
;   <- 0xFFF07459 (sub_FFF0744C) [Code_Near_Call]
;   <- 0xFFF07510 (sub_FFF07504) [Code_Near_Call]
;   <- 0xFFF07547 (sub_FFF0752D) [Code_Near_Call]
;   <- 0xFFF075BD (sub_FFF075B0) [Code_Near_Call]
;   <- 0xFFF08099 (sub_FFF08046) [Code_Near_Call]
;   <- 0xFFF0830A (sub_FFF08304) [Code_Near_Call]
;   <- 0xFFF08C8E (sub_FFF08C88) [Code_Near_Call]
;   <- 0xFFF08E64 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF08EC9 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF08F57 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF08F67 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF08F77 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF0960D (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09643 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF096FF (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09778 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09821 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF098A1 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0A565 (sub_FFF0A529) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AABF (sub_FFF1AABF) [Code_Near_Call]
; ============================================================================

sub_FFF1AAD3:
  ; XREF IN: 0xFFF0732A(Code_Near_Call), 0xFFF07394(Code_Near_Call), 0xFFF073BA(Code_Near_Call), 0xFFF073F7(Code_Near_Call), 0xFFF0741C(Code_Near_Call), 0xFFF07459(Code_Near_Call), 0xFFF07510(Code_Near_Call), 0xFFF07547(Code_Near_Call), ... (+16)
  FFF1AAD3  6E67              pushm   r6-r7
  FFF1AAD5  EF27              mov.l   r2, r7
  FFF1AAD7  EF16              mov.l   r1, r6
loc_FFF1AAD9:
  ; XREF IN: 0xFFF1AAE4(Code_Near_Jump)
  FFF1AAD9  FD3861            movu.b  [r6+], r1
  FFF1AADC  39E3FF            bsr.w   sub_FFF1AABF  ; XREF OUT: 0xFFF1AABF:sub_FFF1AABF
  FFF1AADF  6101              cmp     #0, r1
  FFF1AAE1  15                beq.s   loc_FFF1AAE6  ; XREF OUT: 0xFFF1AAE6:loc_FFF1AAE6
  FFF1AAE2  6017              sub     #1, r7
  FFF1AAE4  21F5              bne.b   loc_FFF1AAD9  ; XREF OUT: 0xFFF1AAD9:loc_FFF1AAD9
loc_FFF1AAE6:
  ; XREF IN: 0xFFF1AAE1(Code_Near_Jump)
  FFF1AAE6  3F6702            rtsd    #8, r6-r7
