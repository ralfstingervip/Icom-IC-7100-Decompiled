; ============================================================================
; Function: sub_FFF1AAA0
; Address:  0xFFF1AAA0 - 0xFFF1AABF (size=31 bytes, chunks=1)
; Callers (35):
;   <- 0xFFF2A60A (sub_FFF2A5A1) [Code_Near_Call]
;   <- 0xFFF2AFDB (sub_FFF2AFBF) [Code_Near_Jump]
;   <- 0xFFF2B00C (sub_FFF2AFF0) [Code_Near_Jump]
;   <- 0xFFF3FAD0 (sub_FFF3F9EA) [Code_Near_Call]
;   <- 0xFFF3FADA (sub_FFF3F9EA) [Code_Near_Call]
;   <- 0xFFF508AC (sub_FFF50768) [Code_Near_Call]
;   <- 0xFFF523A2 (sub_FFF52343) [Code_Near_Call]
;   <- 0xFFF52423 (sub_FFF523B2) [Code_Near_Call]
;   <- 0xFFF5388D (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF5397D (sub_FFF53958) [Code_Near_Call]
;   <- 0xFFF58C10 (sub_FFF58AF2) [Code_Near_Call]
;   <- 0xFFF58CC0 (sub_FFF58C9A) [Code_Near_Call]
;   <- 0xFFF58D2A (sub_FFF58CD1) [Code_Near_Call]
;   <- 0xFFF5937D (sub_FFF5934D) [Code_Near_Call]
;   <- 0xFFF593B8 (sub_FFF5934D) [Code_Near_Call]
;   <- 0xFFF59406 (sub_FFF5934D) [Code_Near_Call]
;   <- 0xFFF59427 (sub_FFF5934D) [Code_Near_Call]
;   <- 0xFFF5946C (sub_FFF5945E) [Code_Near_Call]
;   <- 0xFFF59480 (sub_FFF5945E) [Code_Near_Call]
;   <- 0xFFF5948E (sub_FFF5945E) [Code_Near_Call]
;   <- 0xFFF5949C (sub_FFF5945E) [Code_Near_Call]
;   <- 0xFFF594AA (sub_FFF5945E) [Code_Near_Call]
;   <- 0xFFF594D6 (sub_FFF5945E) [Code_Near_Call]
;   <- 0xFFF597B9 (sub_FFF59793) [Code_Near_Call]
;   <- 0xFFF59D70 (sub_FFF59D52) [Code_Near_Call]
;   <- 0xFFF59D87 (sub_FFF59D52) [Code_Near_Jump]
;   <- 0xFFF5A90E (sub_FFF5A8AD) [Code_Near_Call]
;   <- 0xFFF5A94B (sub_FFF5A8AD) [Code_Near_Call]
;   <- 0xFFF5AA81 (sub_FFF5AA23) [Code_Near_Call]
;   <- 0xFFF5AAC6 (sub_FFF5A847) [Code_Near_Call]
;   <- 0xFFF5ADA3 (sub_FFF5ACEE) [Code_Near_Call]
;   <- 0xFFF5B533 (sub_FFF5B4AB) [Code_Near_Call]
;   <- 0xFFF5B5E0 (sub_FFF5B56C) [Code_Near_Call]
;   <- 0xFFF5B697 (sub_FFF5B651) [Code_Near_Call]
;   <- 0xFFF5BDF4 (sub_FFF5BCDC) [Code_Near_Call]
; ============================================================================

sub_FFF1AAA0:
  ; XREF IN: 0xFFF2A60A(Code_Near_Call), 0xFFF2AFDB(Code_Near_Jump), 0xFFF2B00C(Code_Near_Jump), 0xFFF3FAD0(Code_Near_Call), 0xFFF3FADA(Code_Near_Call), 0xFFF508AC(Code_Near_Call), 0xFFF523A2(Code_Near_Call), 0xFFF52423(Code_Near_Call), ... (+27)
  FFF1AAA0  FDA325            shar    #3, r2, r5
  FFF1AAA3  4B51              add     r5, r1
  FFF1AAA5  FB420CB0F9FF      mov.l   #unk_FFF9B00C, r4  ; XREF OUT: 0xFFF9B00C:unk_FFF9B00C
  FFF1AAAB  6472              and     #7, r2
  FFF1AAAD  FEC245            movu.b  [r2, r4], r5
  FFF1AAB0  5814              movu.b  [r1], r4
  FFF1AAB2  6103              cmp     #0, r3
  FFF1AAB4  14                beq.s   loc_FFF1AAB8  ; XREF OUT: 0xFFF1AAB8:loc_FFF1AAB8
  FFF1AAB5  5754              or      r5, r4
  FFF1AAB7  0D                bra.s   loc_FFF1AABC  ; XREF OUT: 0xFFF1AABC:loc_FFF1AABC
loc_FFF1AAB8:
  ; XREF IN: 0xFFF1AAB4(Code_Near_Jump)
  FFF1AAB8  7E05              not     r5
  FFF1AABA  5354              and     r5, r4
loc_FFF1AABC:
  ; XREF IN: 0xFFF1AAB7(Code_Near_Jump)
  FFF1AABC  C314              mov.b   r4, [r1]
  FFF1AABE  02                rts
