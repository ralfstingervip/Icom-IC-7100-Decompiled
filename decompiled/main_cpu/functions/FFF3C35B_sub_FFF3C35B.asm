; ============================================================================
; Function: sub_FFF3C35B
; Address:  0xFFF3C35B - 0xFFF3C37C (size=33 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF090E0 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF09458 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF09463 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0947D (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF095E0 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0A1D6 (sub_FFF0A0F0) [Code_Near_Call]
;   <- 0xFFF0A448 (sub_FFF0A3BA) [Code_Near_Call]
;   <- 0xFFF36908 (sub_FFF368DF) [Code_Near_Call]
;   <- 0xFFF36913 (sub_FFF368DF) [Code_Near_Call]
;   <- 0xFFF36953 (sub_FFF368DF) [Code_Near_Call]
;   <- 0xFFF3BECE (sub_FFF3BEB5) [Code_Near_Call]
;   <- 0xFFF3BED8 (sub_FFF3BEB5) [Code_Near_Call]
;   <- 0xFFF3BEE1 (sub_FFF3BEB5) [Code_Near_Call]
;   <- 0xFFF3C539 (sub_FFF3C536) [Code_Near_Call]
;   <- 0xFFF3C550 (sub_FFF3C536) [Code_Near_Call]
;   <- 0xFFF3C585 (sub_FFF3C582) [Code_Near_Call]
;   <- 0xFFF663FB (sub_FFF6637D) [Code_Near_Call]
;   <- 0xFFF66406 (sub_FFF6637D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3C334 (sub_FFF3C334) [Code_Near_Call]
; ============================================================================

sub_FFF3C35B:
  ; XREF IN: 0xFFF090E0(Code_Near_Call), 0xFFF09458(Code_Near_Call), 0xFFF09463(Code_Near_Call), 0xFFF0947D(Code_Near_Call), 0xFFF095E0(Code_Near_Call), 0xFFF0A1D6(Code_Near_Call), 0xFFF0A448(Code_Near_Call), 0xFFF36908(Code_Near_Call), ... (+10)
  FFF3C35B  6E67              pushm   r6-r7
  FFF3C35D  5F17              movu.w  r1, r7
  FFF3C35F  EF71              mov.l   r7, r1
  FFF3C361  39D3FF            bsr.w   sub_FFF3C334  ; XREF OUT: 0xFFF3C334:sub_FFF3C334
  FFF3C364  6606              mov.l   #0, r6
  FFF3C366  6101              cmp     #0, r1
  FFF3C368  210D              bne.b   loc_FFF3C375  ; XREF OUT: 0xFFF3C375:loc_FFF3C375
  FFF3C36A  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C370  06C55705          cmp     0Ah[r5].uw, r7
  FFF3C374  1B                bne.s   loc_FFF3C377  ; XREF OUT: 0xFFF3C377:loc_FFF3C377
loc_FFF3C375:
  ; XREF IN: 0xFFF3C368(Code_Near_Jump)
  FFF3C375  6616              mov.l   #1, r6
loc_FFF3C377:
  ; XREF IN: 0xFFF3C374(Code_Near_Jump)
  FFF3C377  EF61              mov.l   r6, r1
  FFF3C379  3F6702            rtsd    #8, r6-r7
