; ============================================================================
; Function: sub_FFF4A49F
; Address:  0xFFF4A49F - 0xFFF4A521 (size=130 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF11592 (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF117A9 (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF30C1B (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF31344 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF3137A (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF4A5C5 (sub_FFF4A59D) [Code_Near_Call]
;   <- 0xFFF4A665 (sub_FFF4A63D) [Code_Near_Call]
;   <- 0xFFF4A699 (sub_FFF4A675) [Code_Near_Call]
;   <- 0xFFF54E1E (sub_FFF54E12) [Code_Near_Jump]
;   <- 0xFFF551A0 (sub_FFF55150) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4A413 (sub_FFF4A413) [Code_Near_Call]
; ============================================================================

sub_FFF4A49F:
  ; XREF IN: 0xFFF11592(Code_Near_Call), 0xFFF117A9(Code_Near_Call), 0xFFF30C1B(Code_Near_Call), 0xFFF31344(Code_Near_Call), 0xFFF3137A(Code_Near_Call), 0xFFF4A5C5(Code_Near_Call), 0xFFF4A665(Code_Near_Call), 0xFFF4A699(Code_Near_Call), ... (+2)
  FFF4A49F  6E6A              pushm   r6-r10
  FFF4A4A1  EF27              mov.l   r2, r7
  FFF4A4A3  EF19              mov.l   r1, r9
  FFF4A4A5  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF4A4AB  66A3              mov.l   #0Ah, r3
  FFF4A4AD  EF71              mov.l   r7, r1
  FFF4A4AF  054C1103          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4A4B3  6101              cmp     #0, r1
  FFF4A4B5  2060              beq.b   loc_FFF4A515  ; XREF OUT: 0xFFF4A515:loc_FFF4A515
  FFF4A4B7  5871              movu.b  [r7], r1
  FFF4A4B9  66AA              mov.l   #0Ah, r10
  FFF4A4BB  3958FF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A4BE  FF361A            mul     r1, r10, r6
  FFF4A4C1  B079              movu.b  1[r7], r1
  FFF4A4C3  3950FF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A4C6  FF2561            add     r6, r1, r5
  FFF4A4C9  B0F1              movu.b  2[r7], r1
  FFF4A4CB  FF385A            mul     r5, r10, r8
  FFF4A4CE  3945FF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A4D1  4B18              add     r1, r8
  FFF4A4D3  B0F9              movu.b  3[r7], r1
  FFF4A4D5  393EFF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A4D8  FF361A            mul     r1, r10, r6
  FFF4A4DB  B171              movu.b  4[r7], r1
  FFF4A4DD  3936FF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A4E0  FF2561            add     r6, r1, r5
  FFF4A4E3  B179              movu.b  5[r7], r1
  FFF4A4E5  FF365A            mul     r5, r10, r6
  FFF4A4E8  392BFF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A4EB  FF2561            add     r6, r1, r5
  FFF4A4EE  B1F1              movu.b  6[r7], r1
  FFF4A4F0  FF365A            mul     r5, r10, r6
  FFF4A4F3  3920FF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A4F6  FF2561            add     r6, r1, r5
  FFF4A4F9  B1F9              movu.b  7[r7], r1
  FFF4A4FB  FF365A            mul     r5, r10, r6
  FFF4A4FE  3915FF            bsr.w   sub_FFF4A413  ; XREF OUT: 0xFFF4A413:sub_FFF4A413
  FFF4A501  4B16              add     r1, r6
  FFF4A503  FDA864            shar    #8, r6, r4
  FFF4A506  C398              mov.b   r8, [r9]
  FFF4A508  C79401            mov.b   r4, 1[r9]
  FFF4A50B  C79602            mov.b   r6, 2[r9]
  FFF4A50E  C5790903          mov.b   9[r7], 3[r9]
  FFF4A512  3F6A05            rtsd    #14h, r6-r10
loc_FFF4A515:
  ; XREF IN: 0xFFF4A4B5(Code_Near_Jump)
  FFF4A515  EF91              mov.l   r9, r1
  FFF4A517  6643              mov.l   #4, r3
  FFF4A519  7542FF            mov.l   #-1, r2
  FFF4A51C  7F88              sstr.b
  FFF4A51E  3F6A05            rtsd    #14h, r6-r10
