; ============================================================================
; Function: sub_FFF4A428
; Address:  0xFFF4A428 - 0xFFF4A49F (size=119 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF1155F (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF1179C (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF30C0E (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF31337 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF31370 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF4A5B9 (sub_FFF4A59D) [Code_Near_Call]
;   <- 0xFFF4A659 (sub_FFF4A63D) [Code_Near_Call]
;   <- 0xFFF4A690 (sub_FFF4A675) [Code_Near_Call]
;   <- 0xFFF54E05 (sub_FFF54DF9) [Code_Near_Jump]
;   <- 0xFFF55194 (sub_FFF55150) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4A413 (sub_FFF4A413) [Code_Near_Call]
; ============================================================================

sub_FFF4A428:
  ; XREF IN: 0xFFF1155F(Code_Near_Call), 0xFFF1179C(Code_Near_Call), 0xFFF30C0E(Code_Near_Call), 0xFFF31337(Code_Near_Call), 0xFFF31370(Code_Near_Call), 0xFFF4A5B9(Code_Near_Call), 0xFFF4A659(Code_Near_Call), 0xFFF4A690(Code_Near_Call), ... (+2)
  FFF4A428  6E6A              pushm   r6-r10
  FFF4A42A  EF27              mov.l   r2, r7
  FFF4A42C  EF19              mov.l   r1, r9
  FFF4A42E  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF4A434  6693              mov.l   #9, r3
  FFF4A436  EF71              mov.l   r7, r1
  FFF4A438  05C31103          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4A43C  6101              cmp     #0, r1
  FFF4A43E  2055              beq.b   loc_FFF4A493  ; XREF OUT: 0xFFF4A493:loc_FFF4A493
  FFF4A440  5871              movu.b  [r7], r1
  FFF4A442  66AA              mov.l   #0Ah, r10
  FFF4A444  39CFFF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A447  FF381A            mul     r1, r10, r8
  FFF4A44A  B079              movu.b  1[r7], r1
  FFF4A44C  39C7FF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A44F  4B18              add     r1, r8
  FFF4A451  B0F1              movu.b  2[r7], r1
  FFF4A453  39C0FF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A456  FF361A            mul     r1, r10, r6
  FFF4A459  B0F9              movu.b  3[r7], r1
  FFF4A45B  39B8FF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A45E  FF2561            add     r6, r1, r5
  FFF4A461  B171              movu.b  4[r7], r1
  FFF4A463  FF365A            mul     r5, r10, r6
  FFF4A466  39ADFF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A469  FF2561            add     r6, r1, r5
  FFF4A46C  B179              movu.b  5[r7], r1
  FFF4A46E  FF365A            mul     r5, r10, r6
  FFF4A471  39A2FF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A474  FF2561            add     r6, r1, r5
  FFF4A477  B1F1              movu.b  6[r7], r1
  FFF4A479  FF365A            mul     r5, r10, r6
  FFF4A47C  3997FF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A47F  4B16              add     r1, r6
  FFF4A481  FDA865            shar    #8, r6, r5
  FFF4A484  C398              mov.b   r8, [r9]
  FFF4A486  C79501            mov.b   r5, 1[r9]
  FFF4A489  C79602            mov.b   r6, 2[r9]
  FFF4A48C  C5790803          mov.b   8[r7], 3[r9]
  FFF4A490  3F6A05            rtsd    #14h, r6-r10
loc_FFF4A493:
  ; XREF IN: 0xFFF4A43E(Code_Near_Jump)
  FFF4A493  EF91              mov.l   r9, r1
  FFF4A495  6643              mov.l   #4, r3
  FFF4A497  7542FF            mov.l   #-1, r2
  FFF4A49A  7F88              sstr.b
  FFF4A49C  3F6A05            rtsd    #14h, r6-r10
