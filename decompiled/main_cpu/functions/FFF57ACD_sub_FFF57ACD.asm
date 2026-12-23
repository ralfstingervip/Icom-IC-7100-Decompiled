; ============================================================================
; Function: sub_FFF57ACD
; Address:  0xFFF57ACD - 0xFFF57AF7 (size=42 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D2E3 (sub_FFF4D2B3) [Code_Near_Call]
;   <- 0xFFF65C44 (sub_FFF65B7E) [Code_Near_Call]
; ============================================================================

sub_FFF57ACD:
  ; XREF IN: 0xFFF4D2E3(Code_Near_Call), 0xFFF65C44(Code_Near_Call)
  FFF57ACD  6E67              pushm   r6-r7
  FFF57ACF  711501            add     #1, r1, r5
  FFF57AD2  EF27              mov.l   r2, r7
  FFF57AD4  EF16              mov.l   r1, r6
  FFF57AD6  6663              mov.l   #6, r3
  FFF57AD8  4725              cmp     r2, r5
  FFF57ADA  2A08              bgt.b   loc_FFF57AE2  ; XREF OUT: 0xFFF57AE2:loc_FFF57AE2
  FFF57ADC  EF51              mov.l   r5, r1
  FFF57ADE  7F8F              smovf
  FFF57AE0  2E0D              bra.b   loc_FFF57AED  ; XREF OUT: 0xFFF57AED:loc_FFF57AED
loc_FFF57AE2:
  ; XREF IN: 0xFFF57ADA(Code_Near_Jump)
  FFF57AE2  FF2153            add     r5, r3, r1
  FFF57AE5  4B32              add     r3, r2
  FFF57AE7  6011              sub     #1, r1
  FFF57AE9  6012              sub     #1, r2
  FFF57AEB  7F8B              smovb
loc_FFF57AED:
  ; XREF IN: 0xFFF57AE0(Code_Near_Jump)
  FFF57AED  F8642F            mov.b   #2Fh, [r6] ; '/'
  FFF57AF0  C5760707          mov.b   7[r7], 7[r6]
  FFF57AF4  3F6702            rtsd    #8, r6-r7
