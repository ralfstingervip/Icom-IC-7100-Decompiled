; ============================================================================
; Function: sub_FFF2E6B7
; Address:  0xFFF2E6B7 - 0xFFF2E6C3 (size=12 bytes, chunks=1)
; Callers (32):
;   <- 0xFFF14C20 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF26974 (sub_FFF26956) [Code_Near_Call]
;   <- 0xFFF2E67B (sub_FFF2E667) [Code_Near_Call]
;   <- 0xFFF2E68E (sub_FFF2E667) [Code_Near_Call]
;   <- 0xFFF2E712 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2E775 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2F36B (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2F507 (sub_FFF2F4CF) [Code_Near_Call]
;   <- 0xFFF2F579 (sub_FFF2F4CF) [Code_Near_Call]
;   <- 0xFFF30085 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF30346 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30702 (sub_FFF306E7) [Code_Near_Call]
;   <- 0xFFF308F6 (sub_FFF308DF) [Code_Near_Call]
;   <- 0xFFF30950 (sub_FFF30939) [Code_Near_Call]
;   <- 0xFFF315BD (sub_FFF315A4) [Code_Near_Call]
;   <- 0xFFF31610 (sub_FFF315A4) [Code_Near_Call]
;   <- 0xFFF3180C (sub_FFF317E5) [Code_Near_Call]
;   <- 0xFFF31B38 (sub_FFF31B1B) [Code_Near_Call]
;   <- 0xFFF31BB5 (sub_FFF31B98) [Code_Near_Call]
;   <- 0xFFF31C34 (sub_FFF31C17) [Code_Near_Call]
;   <- 0xFFF31C94 (sub_FFF31C77) [Code_Near_Call]
;   <- 0xFFF31CDB (sub_FFF31CBC) [Code_Near_Call]
;   <- 0xFFF31D9B (sub_FFF31D7E) [Code_Near_Call]
;   <- 0xFFF3286D (sub_FFF3285B) [Code_Near_Call]
;   <- 0xFFF328E3 (sub_FFF328D1) [Code_Near_Call]
;   <- 0xFFF32932 (sub_FFF32920) [Code_Near_Call]
;   <- 0xFFF329A7 (sub_FFF32966) [Code_Near_Call]
;   <- 0xFFF32C6A (sub_FFF32C52) [Code_Near_Call]
;   <- 0xFFF32CAB (sub_FFF32C92) [Code_Near_Call]
;   <- 0xFFF33A8D (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF33CB8 (sub_FFF33C9F) [Code_Near_Call]
;   <- 0xFFF3408B (sub_FFF34034) [Code_Near_Call]
; ============================================================================

sub_FFF2E6B7:
  ; XREF IN: 0xFFF14C20(Code_Near_Call), 0xFFF26974(Code_Near_Call), 0xFFF2E67B(Code_Near_Call), 0xFFF2E68E(Code_Near_Call), 0xFFF2E712(Code_Near_Call), 0xFFF2E775(Code_Near_Call), 0xFFF2F36B(Code_Near_Call), 0xFFF2F507(Code_Near_Call), ... (+24)
  FFF2E6B7  6040              sub     #4, sp
  FFF2E6B9  D302              mov.w   r2, 4+var_4[sp]
  FFF2E6BB  C40101            mov.b   4+var_4[sp], 1[r1]
  FFF2E6BE  C10101            mov.b   4+var_3[sp], [r1]
  FFF2E6C1  6701              rtsd    #1
