; ============================================================================
; Function: sub_FFF1A9C9
; Address:  0xFFF1A9C9 - 0xFFF1A9E2 (size=25 bytes, chunks=1)
; Callers (77):
;   <- 0xFFF0AABA (sub_FFF0AAB4) [Code_Near_Call]
;   <- 0xFFF0ABD3 (sub_FFF0ABCD) [Code_Near_Call]
;   <- 0xFFF0AE23 (sub_FFF0ADF0) [Code_Near_Call]
;   <- 0xFFF0B34D (sub_FFF0B2CD) [Code_Near_Call]
;   <- 0xFFF0B48C (sub_FFF0B3EB) [Code_Near_Call]
;   <- 0xFFF0B4A0 (sub_FFF0B3EB) [Code_Near_Call]
;   <- 0xFFF0B4C9 (sub_FFF0B3EB) [Code_Near_Call]
;   <- 0xFFF0B4D8 (sub_FFF0B3EB) [Code_Near_Call]
;   <- 0xFFF0B531 (sub_FFF0B3EB) [Code_Near_Call]
;   <- 0xFFF0B698 (sub_FFF0B68C) [Code_Near_Call]
;   <- 0xFFF0B71B (sub_FFF0B714) [Code_Near_Call]
;   <- 0xFFF0B765 (sub_FFF0B75E) [Code_Near_Call]
;   <- 0xFFF1A9F0 (sub_FFF1A9E2) [Code_Near_Call]
;   <- 0xFFF1AA02 (sub_FFF1A9E2) [Code_Near_Call]
;   <- 0xFFF1AA52 (sub_FFF1AA0A) [Code_Near_Call]
;   <- 0xFFF2548F (sub_FFF253DE) [Code_Near_Call]
;   <- 0xFFF26C2E (sub_FFF26C28) [Code_Near_Call]
;   <- 0xFFF26C9B (sub_FFF26C8B) [Code_Near_Call]
;   <- 0xFFF26D37 (sub_FFF26D29) [Code_Near_Call]
;   <- 0xFFF270A6 (sub_FFF27052) [Code_Near_Call]
;   <- 0xFFF27157 (sub_FFF27052) [Code_Near_Call]
;   <- 0xFFF272A8 (sub_FFF27237) [Code_Near_Call]
;   <- 0xFFF27450 (sub_FFF2739D) [Code_Near_Call]
;   <- 0xFFF27E39 (sub_FFF27E22) [Code_Near_Call]
;   <- 0xFFF2DB15 (sub_FFF2DAAE) [Code_Near_Call]
;   <- 0xFFF2DB1D (sub_FFF2DAAE) [Code_Near_Call]
;   <- 0xFFF31E94 (sub_FFF31E7F) [Code_Near_Call]
;   <- 0xFFF31F05 (sub_FFF31EE6) [Code_Near_Call]
;   <- 0xFFF31F85 (sub_FFF31F25) [Code_Near_Call]
;   <- 0xFFF31F98 (sub_FFF31F25) [Code_Near_Call]
;   <- 0xFFF495DD (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF495E6 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF495EF (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF495F8 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49601 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF4960F (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF4978F (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49798 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF497A1 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF497AD (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF497B6 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF497C6 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF49D27 (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF49D2F (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF49D37 (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF49D65 (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF49D6D (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF49D75 (sub_FFF49CD3) [Code_Near_Call]
;   <- 0xFFF4AB1E (sub_FFF4AA7D) [Code_Near_Call]
;   <- 0xFFF4AB26 (sub_FFF4AA7D) [Code_Near_Call]
;   ... (27 more callers)
; ============================================================================

sub_FFF1A9C9:
  ; XREF IN: 0xFFF0AABA(Code_Near_Call), 0xFFF0ABD3(Code_Near_Call), 0xFFF0AE23(Code_Near_Call), 0xFFF0B34D(Code_Near_Call), 0xFFF0B48C(Code_Near_Call), 0xFFF0B4A0(Code_Near_Call), 0xFFF0B4C9(Code_Near_Call), 0xFFF0B4D8(Code_Near_Call), ... (+69)
  FFF1A9C9  5B14              movu.b  r1, r4
  FFF1A9CB  66A3              mov.l   #0Ah, r3
  FFF1A9CD  EF45              mov.l   r4, r5
  FFF1A9CF  FC2335            div     r3, r5
  FFF1A9D2  EF41              mov.l   r4, r1
  FFF1A9D4  FC2331            div     r3, r1
  FFF1A9D7  4F35              mul     r3, r5
  FFF1A9D9  4354              sub     r5, r4
  FFF1A9DB  6C41              shll    #4, r1
  FFF1A9DD  4B41              add     r4, r1
  FFF1A9DF  5B11              movu.b  r1, r1
  FFF1A9E1  02                rts
