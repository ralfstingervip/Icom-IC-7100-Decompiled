; ============================================================================
; Function: sub_FFF2501F
; Address:  0xFFF2501F - 0xFFF25044 (size=37 bytes, chunks=1)
; Callers (37):
;   <- 0xFFF1125D (sub_FFF268CD) [Code_Near_Call]
;   <- 0xFFF1469A (sub_FFF145D5) [Code_Near_Jump]
;   <- 0xFFF14A05 (sub_FFF14968) [Code_Near_Call]
;   <- 0xFFF14AC8 (sub_FFF14A1F) [Code_Near_Call]
;   <- 0xFFF15610 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF26559 (sub_FFF2652E) [Code_Near_Call]
;   <- 0xFFF2663C (sub_FFF2652E) [Code_Near_Call]
;   <- 0xFFF26A59 (sub_FFF26956) [Code_Near_Jump]
;   <- 0xFFF289C0 (sub_FFF288CC) [Code_Near_Call]
;   <- 0xFFF28A6F (sub_FFF288CC) [Code_Near_Call]
;   <- 0xFFF2F376 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2F54E (sub_FFF2F4CF) [Code_Near_Call]
;   <- 0xFFF2F5E4 (sub_FFF2F4CF) [Code_Near_Call]
;   <- 0xFFF30321 (sub_FFF3006C) [Code_Near_Jump]
;   <- 0xFFF306C4 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF308DB (sub_FFF306E7) [Code_Near_Jump]
;   <- 0xFFF30935 (sub_FFF308DF) [Code_Near_Jump]
;   <- 0xFFF30968 (sub_FFF30939) [Code_Near_Jump]
;   <- 0xFFF316A6 (sub_FFF315A4) [Code_Near_Call]
;   <- 0xFFF31B94 (sub_FFF31B1B) [Code_Near_Jump]
;   <- 0xFFF31C05 (sub_FFF31B98) [Code_Near_Call]
;   <- 0xFFF31C62 (sub_FFF31C17) [Code_Near_Call]
;   <- 0xFFF31CB8 (sub_FFF31C77) [Code_Near_Jump]
;   <- 0xFFF31D61 (sub_FFF31CBC) [Code_Near_Call]
;   <- 0xFFF31E17 (sub_FFF31D7E) [Code_Near_Call]
;   <- 0xFFF328AD (sub_FFF3285B) [Code_Near_Jump]
;   <- 0xFFF3291C (sub_FFF328D1) [Code_Near_Jump]
;   <- 0xFFF32954 (sub_FFF32920) [Code_Near_Call]
;   <- 0xFFF329E6 (sub_FFF32966) [Code_Near_Jump]
;   <- 0xFFF32C8E (sub_FFF32C52) [Code_Near_Jump]
;   <- 0xFFF32E01 (sub_FFF32C92) [Code_Near_Call]
;   <- 0xFFF3340A (sub_FFF3324E) [Code_Near_Call]
;   <- 0xFFF33A70 (sub_FFF33682) [Code_Near_Jump]
;   <- 0xFFF33C95 (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF33E8E (sub_FFF33C9F) [Code_Near_Call]
;   <- 0xFFF34112 (sub_FFF34034) [Code_Near_Call]
;   <- 0xFFF37745 (sub_FFF37575) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1D8B4 (sub_FFF1D8B4) [Code_Near_Call]
;   -> 0xFFF1D88D (sub_FFF1D88D) [Code_Near_Call]
; ============================================================================

sub_FFF2501F:
  ; XREF IN: 0xFFF1125D(Code_Near_Call), 0xFFF1469A(Code_Near_Jump), 0xFFF14A05(Code_Near_Call), 0xFFF14AC8(Code_Near_Call), 0xFFF15610(Code_Near_Call), 0xFFF26559(Code_Near_Call), 0xFFF2663C(Code_Near_Call), 0xFFF26A59(Code_Near_Jump), ... (+29)
  FFF2501F  6E69              pushm   r6-r9
  FFF25021  EF29              mov.l   r2, r9
  FFF25023  EF17              mov.l   r1, r7
  FFF25025  058F88FF          bsr.a   sub_FFF1D8B4  ; XREF OUT: 0xFFF1D8B4:sub_FFF1D8B4
  FFF25029  EF18              mov.l   r1, r8
  FFF2502B  B019              movu.b  1[r1], r1
  FFF2502D  6606              mov.l   #0, r6
  FFF2502F  6101              cmp     #0, r1
  FFF25031  200E              beq.b   loc_FFF2503F  ; XREF OUT: 0xFFF2503F:loc_FFF2503F
  FFF25033  055A88FF          bsr.a   sub_FFF1D88D  ; XREF OUT: 0xFFF1D88D:sub_FFF1D88D
  FFF25037  5B75              movu.b  r7, r5
  FFF25039  4715              cmp     r1, r5
  FFF2503B  1C                bne.s   loc_FFF2503F  ; XREF OUT: 0xFFF2503F:loc_FFF2503F
  FFF2503C  598601            movu.b  1[r8], r6
loc_FFF2503F:
  ; XREF IN: 0xFFF25031(Code_Near_Jump), 0xFFF2503B(Code_Near_Jump)
  FFF2503F  C396              mov.b   r6, [r9]
  FFF25041  3F6904            rtsd    #10h, r6-r9
