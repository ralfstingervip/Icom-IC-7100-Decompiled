; ============================================================================
; Function: sub_FFF35737
; Address:  0xFFF35737 - 0xFFF35752 (size=27 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF35709 (sub_FFF356FF) [Code_Near_Call]
;   <- 0xFFF35717 (sub_FFF356FF) [Code_Near_Call]
;   <- 0xFFF3571F (sub_FFF356FF) [Code_Near_Call]
;   <- 0xFFF35727 (sub_FFF356FF) [Code_Near_Call]
;   <- 0xFFF3572F (sub_FFF356FF) [Code_Near_Call]
; ============================================================================

sub_FFF35737:
  ; XREF IN: 0xFFF35709(Code_Near_Call), 0xFFF35717(Code_Near_Call), 0xFFF3571F(Code_Near_Call), 0xFFF35727(Code_Near_Call), 0xFFF3572F(Code_Near_Call)
  FFF35737  B892              movu.w  4[r1], r2
  FFF35739  B81D              movu.w  2[r1], r5
  FFF3573B  EF23              mov.l   r2, r3
  FFF3573D  751355            mul     #55h, r3 ; 'U'
  FFF35740  4F25              mul     r2, r5
  FFF35742  06E00915          divu    [r1].uw, r5
  FFF35746  B89C              movu.w  6[r1], r4
  FFF35748  5F55              movu.w  r5, r5
  FFF3574A  4354              sub     r5, r4
  FFF3574C  FC2743            divu    r4, r3
  FFF3574F  5F31              movu.w  r3, r1
  FFF35751  02                rts
