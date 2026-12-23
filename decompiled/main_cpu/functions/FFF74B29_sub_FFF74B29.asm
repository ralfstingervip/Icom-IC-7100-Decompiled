; ============================================================================
; Function: sub_FFF74B29
; Address:  0xFFF74B29 - 0xFFF74BA4 (size=123 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF74D57 (sub_FFF74BA4) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF720B5 (sub_FFF720B5) [Code_Near_Call]
;   -> 0xFFF77385 (sub_FFF77385) [Code_Near_Call]
;   -> 0xFFF773A0 (sub_FFF773A0) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
; ============================================================================

sub_FFF74B29:
  ; XREF IN: 0xFFF74D57(Code_Near_Call)
  FFF74B29  6E67              pushm   r6-r7
  FFF74B2B  7100F0            add     #-10h, sp, sp
  FFF74B2E  AF94              mov.l   78h[r1], r4
  FFF74B30  F80600            mov.l   #0, 10h+var_10[sp]
  FFF74B33  ED4520            mov.l   80h[r4], r5
  FFF74B36  6022              sub     #2, r2
  FFF74B38  FD6252            shll    r5, r2
  FFF74B3B  06894224          add     90h[r4].l, r2
  FFF74B3F  EF37              mov.l   r3, r7
  FFF74B41  6623              mov.l   #2, r3
  FFF74B43  EF04              mov.l   sp, r4
  FFF74B45  3970D5            bsr.w   sub_FFF720B5  ; XREF OUT: 0xFFF720B5:sub_FFF720B5
  FFF74B48  6101              cmp     #0, r1
  FFF74B4A  2157              bne.b   loc_FFF74BA1  ; XREF OUT: 0xFFF74BA1:loc_FFF74BA1
  FFF74B4C  A80D              mov.l   10h+var_C[sp], r5
  FFF74B4E  EF01              mov.l   sp, r1
  FFF74B50  715620            add     #20h, r5, r6 ; ' '
  FFF74B53  05322800          bsr.a   sub_FFF77385  ; XREF OUT: 0xFFF77385:sub_FFF77385
  FFF74B57  EF61              mov.l   r6, r1
  FFF74B59  FB22D8F7F9FF      mov.l   #asc_FFF9F7D8, r2; ".."  ; XREF OUT: 0xFFF9F7D8:asc_FFF9F7D8
  FFF74B5F  6623              mov.l   #2, r3
  FFF74B61  7F83              scmpu
  FFF74B63  212A              bne.b   loc_FFF74B8D  ; XREF OUT: 0xFFF74B8D:loc_FFF74B8D
  FFF74B65  B0E5              movu.b  2[r6], r5
  FFF74B67  755520            cmp     #20h, r5 ; ' '
  FFF74B6A  2123              bne.b   loc_FFF74B8D  ; XREF OUT: 0xFFF74B8D:loc_FFF74B8D
  FFF74B6C  FD8875            shlr    #8, r7, r5
  FFF74B6F  86E7              mov.b   r7, 1Ah[r6]
  FFF74B71  86ED              mov.b   r5, 1Bh[r6]
  FFF74B73  FD9075            shlr    #10h, r7, r5
  FFF74B76  6987              shlr    #18h, r7
  FFF74B78  8565              mov.b   r5, 14h[r6]
  FFF74B7A  856F              mov.b   r7, 15h[r6]
  FFF74B7C  EF01              mov.l   sp, r1
  FFF74B7E  FB2A0004          mov.l   #400h, r2
  FFF74B82  051E2800          bsr.a   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
  FFF74B86  EF01              mov.l   sp, r1
  FFF74B88  39DED4            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF74B8B  2E16              bra.b   loc_FFF74BA1  ; XREF OUT: 0xFFF74BA1:loc_FFF74BA1
loc_FFF74B8D:
  ; XREF IN: 0xFFF74B63(Code_Near_Jump), 0xFFF74B6A(Code_Near_Jump)
  FFF74B8D  EF01              mov.l   sp, r1
  FFF74B8F  6602              mov.l   #0, r2
  FFF74B91  050F2800          bsr.a   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
  FFF74B95  EF01              mov.l   sp, r1
  FFF74B97  39CFD4            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF74B9A  FB1AFDB9          mov.l   #-4603h, r1
  FFF74B9E  3F6706            rtsd    #18h, r6-r7
loc_FFF74BA1:
  ; XREF IN: 0xFFF74B4A(Code_Near_Jump), 0xFFF74B8B(Code_Near_Jump)
  FFF74BA1  3F6706            rtsd    #18h, r6-r7
