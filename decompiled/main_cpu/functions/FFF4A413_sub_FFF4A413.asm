; ============================================================================
; Function: sub_FFF4A413
; Address:  0xFFF4A413 - 0xFFF4A428 (size=21 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF4A444 (sub_FFF4A428) [Code_Near_Call]
;   <- 0xFFF4A44C (sub_FFF4A428) [Code_Near_Call]
;   <- 0xFFF4A453 (sub_FFF4A428) [Code_Near_Call]
;   <- 0xFFF4A45B (sub_FFF4A428) [Code_Near_Call]
;   <- 0xFFF4A466 (sub_FFF4A428) [Code_Near_Call]
;   <- 0xFFF4A471 (sub_FFF4A428) [Code_Near_Call]
;   <- 0xFFF4A47C (sub_FFF4A428) [Code_Near_Call]
;   <- 0xFFF4A4BB (sub_FFF4A49F) [Code_Near_Call]
;   <- 0xFFF4A4C3 (sub_FFF4A49F) [Code_Near_Call]
;   <- 0xFFF4A4CE (sub_FFF4A49F) [Code_Near_Call]
;   <- 0xFFF4A4D5 (sub_FFF4A49F) [Code_Near_Call]
;   <- 0xFFF4A4DD (sub_FFF4A49F) [Code_Near_Call]
;   <- 0xFFF4A4E8 (sub_FFF4A49F) [Code_Near_Call]
;   <- 0xFFF4A4F3 (sub_FFF4A49F) [Code_Near_Call]
;   <- 0xFFF4A4FE (sub_FFF4A49F) [Code_Near_Call]
; ============================================================================

sub_FFF4A413:
  ; XREF IN: 0xFFF4A444(Code_Near_Call), 0xFFF4A44C(Code_Near_Call), 0xFFF4A453(Code_Near_Call), 0xFFF4A45B(Code_Near_Call), 0xFFF4A466(Code_Near_Call), 0xFFF4A471(Code_Near_Call), 0xFFF4A47C(Code_Near_Call), 0xFFF4A4BB(Code_Near_Call), ... (+7)
  FFF4A413  5B14              movu.b  r1, r4
  FFF4A415  755430            cmp     #30h, r4 ; '0'
  FFF4A418  290B              blt.b   loc_FFF4A423  ; XREF OUT: 0xFFF4A423:loc_FFF4A423
  FFF4A41A  755439            cmp     #39h, r4 ; '9'
  FFF4A41D  2A06              bgt.b   loc_FFF4A423  ; XREF OUT: 0xFFF4A423:loc_FFF4A423
  FFF4A41F  7141D0            add     #-30h, r4, r1
  FFF4A422  0B                bra.s   loc_FFF4A425  ; XREF OUT: 0xFFF4A425:loc_FFF4A425
loc_FFF4A423:
  ; XREF IN: 0xFFF4A418(Code_Near_Jump), 0xFFF4A41D(Code_Near_Jump)
  FFF4A423  6601              mov.l   #0, r1
loc_FFF4A425:
  ; XREF IN: 0xFFF4A422(Code_Near_Jump)
  FFF4A425  5B11              movu.b  r1, r1
  FFF4A427  02                rts
