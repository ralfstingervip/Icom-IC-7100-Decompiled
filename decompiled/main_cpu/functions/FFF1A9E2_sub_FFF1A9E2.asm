; ============================================================================
; Function: sub_FFF1A9E2
; Address:  0xFFF1A9E2 - 0xFFF1AA0A (size=40 bytes, chunks=1)
; Callers (38):
;   <- 0xFFF05254 (sub_FFF05171) [Code_Near_Call]
;   <- 0xFFF0AA75 (sub_FFF0AA62) [Code_Near_Call]
;   <- 0xFFF0AB23 (sub_FFF0B991) [Code_Near_Call]
;   <- 0xFFF0ABE5 (sub_FFF0ABDF) [Code_Near_Call]
;   <- 0xFFF0B37F (sub_FFF0B2CD) [Code_Near_Call]
;   <- 0xFFF0B469 (sub_FFF0B3EB) [Code_Near_Call]
;   <- 0xFFF17D01 (sub_FFF17CE4) [Code_Near_Call]
;   <- 0xFFF1AA26 (sub_FFF1AA0A) [Code_Near_Call]
;   <- 0xFFF1AA44 (sub_FFF1AA0A) [Code_Near_Call]
;   <- 0xFFF22A80 (sub_FFF22A0E) [Code_Near_Call]
;   <- 0xFFF25371 (sub_FFF25349) [Code_Near_Call]
;   <- 0xFFF25757 (sub_FFF2571E) [Code_Near_Call]
;   <- 0xFFF267AF (sub_FFF2677D) [Code_Near_Call]
;   <- 0xFFF267D6 (sub_FFF2677D) [Code_Near_Call]
;   <- 0xFFF26BE6 (sub_FFF26BD2) [Code_Near_Call]
;   <- 0xFFF26CFA (sub_FFF26CE8) [Code_Near_Call]
;   <- 0xFFF26D82 (sub_FFF26D6A) [Code_Near_Call]
;   <- 0xFFF26F31 (sub_FFF26F21) [Code_Near_Call]
;   <- 0xFFF27031 (sub_FFF26FF4) [Code_Near_Call]
;   <- 0xFFF27CDF (sub_FFF27CCA) [Code_Near_Call]
;   <- 0xFFF27EB6 (sub_FFF27E81) [Code_Near_Call]
;   <- 0xFFF27F0A (sub_FFF27E81) [Code_Near_Call]
;   <- 0xFFF27F7C (sub_FFF27F2F) [Code_Near_Call]
;   <- 0xFFF27FCE (sub_FFF27F2F) [Code_Near_Call]
;   <- 0xFFF2D53B (sub_FFF2D4F9) [Code_Near_Call]
;   <- 0xFFF2FCF3 (sub_FFF2FCD7) [Code_Near_Call]
;   <- 0xFFF31E4B (sub_FFF31E34) [Code_Near_Call]
;   <- 0xFFF32B71 (sub_FFF32B4F) [Code_Near_Call]
;   <- 0xFFF3332D (sub_FFF3324E) [Code_Near_Call]
;   <- 0xFFF33F84 (sub_FFF33F63) [Code_Near_Call]
;   <- 0xFFF3DF03 (sub_FFF3DEA8) [Code_Near_Call]
;   <- 0xFFF3DF34 (sub_FFF3DEA8) [Code_Near_Call]
;   <- 0xFFF5619A (sub_FFF56285) [Code_Near_Call]
;   <- 0xFFF5B8F4 (sub_FFF5B8E1) [Code_Near_Call]
;   <- 0xFFF5BA3B (sub_FFF5B9B9) [Code_Near_Call]
;   <- 0xFFF5C361 (sub_FFF5C34E) [Code_Near_Call]
;   <- 0xFFF621ED (sub_FFF621BF) [Code_Near_Call]
;   <- 0xFFF6C48F (sub_FFF6C47D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF1A9E2:
  ; XREF IN: 0xFFF05254(Code_Near_Call), 0xFFF0AA75(Code_Near_Call), 0xFFF0AB23(Code_Near_Call), 0xFFF0ABE5(Code_Near_Call), 0xFFF0B37F(Code_Near_Call), 0xFFF0B469(Code_Near_Call), 0xFFF17D01(Code_Near_Call), 0xFFF1AA26(Code_Near_Call), ... (+30)
  FFF1A9E2  6E67              pushm   r6-r7
  FFF1A9E4  5F22              movu.w  r2, r2
  FFF1A9E6  EF26              mov.l   r2, r6
  FFF1A9E8  FD748264          div     #64h, r2 ; 'd'
  FFF1A9EC  EF17              mov.l   r1, r7
  FFF1A9EE  5B21              movu.b  r2, r1
  FFF1A9F0  39D9FF            bsr.w   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF1A9F3  EF65              mov.l   r6, r5
  FFF1A9F5  FD748564          div     #64h, r5 ; 'd'
  FFF1A9F9  751564            mul     #64h, r5 ; 'd'
  FFF1A9FC  4356              sub     r5, r6
  FFF1A9FE  C371              mov.b   r1, [r7]
  FFF1AA00  5B61              movu.b  r6, r1
  FFF1AA02  39C7FF            bsr.w   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF1AA05  8079              mov.b   r1, 1[r7]
  FFF1AA07  3F6702            rtsd    #8, r6-r7
