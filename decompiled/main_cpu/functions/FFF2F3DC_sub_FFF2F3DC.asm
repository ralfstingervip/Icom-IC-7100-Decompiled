; ============================================================================
; Function: sub_FFF2F3DC
; Address:  0xFFF2F3DC - 0xFFF2F4CF (size=243 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2E861 (sub_FFF2E6C3) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF32043 (sub_FFF32043) [Code_Near_Call]
;   -> 0xFFF32107 (sub_FFF32107) [Code_Near_Call]
;   -> 0xFFF31E34 (sub_FFF31E34) [Code_Near_Call]
;   -> 0xFFF31E7F (sub_FFF31E7F) [Code_Near_Call]
;   -> 0xFFF31EE6 (sub_FFF31EE6) [Code_Near_Call]
;   -> 0xFFF31F25 (sub_FFF31F25) [Code_Near_Call]
;   -> 0xFFF31FD3 (sub_FFF31FD3) [Code_Near_Call]
;   -> 0xFFF32128 (sub_FFF32128) [Code_Near_Call]
;   -> 0xFFF32222 (sub_FFF32222) [Code_Near_Call]
;   -> 0xFFF322FB (sub_FFF322FB) [Code_Near_Call]
;   -> 0xFFF32491 (sub_FFF32491) [Code_Near_Call]
;   -> 0xFFF3269A (sub_FFF3269A) [Code_Near_Call]
;   -> 0xFFF327DB (sub_FFF327DB) [Code_Near_Call]
;   -> 0xFFF328B1 (sub_FFF328B1) [Code_Near_Call]
; ============================================================================

sub_FFF2F3DC:
  ; XREF IN: 0xFFF2E861(Code_Near_Call)
  FFF2F3DC  7EA6              push.l  r6
  FFF2F3DE  5F2F              movu.w  r2, r15
  FFF2F3E0  5B11              movu.b  r1, r1
  FFF2F3E2  FB321C1DF8FF      mov.l   #unk_FFF81D1C, r3  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF2F3E8  FDC5F5            shll    #5, r15, r5
  FFF2F3EB  4B53              add     r5, r3
  FFF2F3ED  EF15              mov.l   r1, r5
  FFF2F3EF  FB6202B30000      mov.l   #byte_B302, r6  ; XREF OUT: 0x0000B302:byte_B302
  FFF2F3F5  75154E            mul     #4Eh, r5 ; 'N'
  FFF2F3F8  4B56              add     r5, r6
  FFF2F3FA  EF15              mov.l   r1, r5
  FFF2F3FC  FB4223B20000      mov.l   #byte_B223, r4  ; XREF OUT: 0x0000B223:byte_B223
  FFF2F402  751519            mul     #19h, r5
  FFF2F405  FF2145            add     r4, r5, r1
  FFF2F408  B735              movu.b  1Ch[r3], r5
  FFF2F40A  6035              sub     #3, r5
  FFF2F40C  61E5              cmp     #0Eh, r5
  FFF2F40E  2505              bleu.b  loc_FFF2F413  ; XREF OUT: 0xFFF2F413:loc_FFF2F413
  FFF2F410  38BC00            bra.w   loc_FFF2F4CC  ; XREF OUT: 0xFFF2F4CC:loc_FFF2F4CC
loc_FFF2F413:
  ; XREF IN: 0xFFF2F40E(Code_Near_Jump)
  FFF2F413  FBE256FBF9FF      mov.l   #unk_FFF9FB56, r14  ; XREF OUT: 0xFFF9FB56:unk_FFF9FB56
  FFF2F419  FE55EE            mov.w   [r5, r14], r14
  FFF2F41C  7F4E              bra.l   r14
  FFF2F41E  EF61              mov.l   r6, r1
  FFF2F420  EF32              mov.l   r3, r2
  FFF2F422  39212C            bsr.w   sub_FFF32043  ; XREF OUT: 0xFFF32043:sub_FFF32043
  FFF2F425  3F6601            rtsd    #4, r6-r6
  FFF2F428  EF61              mov.l   r6, r1
  FFF2F42A  EF32              mov.l   r3, r2
  FFF2F42C  39DB2C            bsr.w   sub_FFF32107  ; XREF OUT: 0xFFF32107:sub_FFF32107
  FFF2F42F  3F6601            rtsd    #4, r6-r6
  FFF2F432  716101            add     #1, r6, r1
  FFF2F435  754246            mov.l   #46h, r2 ; 'F'
  FFF2F438  39FC29            bsr.w   sub_FFF31E34  ; XREF OUT: 0xFFF31E34:sub_FFF31E34
  FFF2F43B  388E00            bra.w   loc_FFF2F4C9  ; XREF OUT: 0xFFF2F4C9:loc_FFF2F4C9
  FFF2F43E  716101            add     #1, r6, r1
  FFF2F441  754246            mov.l   #46h, r2 ; 'F'
  FFF2F444  393B2A            bsr.w   sub_FFF31E7F  ; XREF OUT: 0xFFF31E7F:sub_FFF31E7F
  FFF2F447  388200            bra.w   loc_FFF2F4C9  ; XREF OUT: 0xFFF2F4C9:loc_FFF2F4C9
  FFF2F44A  716101            add     #1, r6, r1
  FFF2F44D  754246            mov.l   #46h, r2 ; 'F'
  FFF2F450  39962A            bsr.w   sub_FFF31EE6  ; XREF OUT: 0xFFF31EE6:sub_FFF31EE6
  FFF2F453  2E76              bra.b   loc_FFF2F4C9  ; XREF OUT: 0xFFF2F4C9:loc_FFF2F4C9
  FFF2F455  716101            add     #1, r6, r1
  FFF2F458  754246            mov.l   #46h, r2 ; 'F'
  FFF2F45B  39CA2A            bsr.w   sub_FFF31F25  ; XREF OUT: 0xFFF31F25:sub_FFF31F25
  FFF2F45E  2E6B              bra.b   loc_FFF2F4C9  ; XREF OUT: 0xFFF2F4C9:loc_FFF2F4C9
  FFF2F460  716101            add     #1, r6, r1
  FFF2F463  754246            mov.l   #46h, r2 ; 'F'
  FFF2F466  396D2B            bsr.w   sub_FFF31FD3  ; XREF OUT: 0xFFF31FD3:sub_FFF31FD3
  FFF2F469  2E60              bra.b   loc_FFF2F4C9  ; XREF OUT: 0xFFF2F4C9:loc_FFF2F4C9
  FFF2F46B  716101            add     #1, r6, r1
  FFF2F46E  754246            mov.l   #46h, r2 ; 'F'
  FFF2F471  39B72C            bsr.w   sub_FFF32128  ; XREF OUT: 0xFFF32128:sub_FFF32128
  FFF2F474  2E55              bra.b   loc_FFF2F4C9  ; XREF OUT: 0xFFF2F4C9:loc_FFF2F4C9
  FFF2F476  716101            add     #1, r6, r1
  FFF2F479  754246            mov.l   #46h, r2 ; 'F'
  FFF2F47C  39A62D            bsr.w   sub_FFF32222  ; XREF OUT: 0xFFF32222:sub_FFF32222
  FFF2F47F  2E4A              bra.b   loc_FFF2F4C9  ; XREF OUT: 0xFFF2F4C9:loc_FFF2F4C9
  FFF2F481  716101            add     #1, r6, r1
  FFF2F484  754246            mov.l   #46h, r2 ; 'F'
  FFF2F487  39742E            bsr.w   sub_FFF322FB  ; XREF OUT: 0xFFF322FB:sub_FFF322FB
  FFF2F48A  2E3F              bra.b   loc_FFF2F4C9  ; XREF OUT: 0xFFF2F4C9:loc_FFF2F4C9
  FFF2F48C  716101            add     #1, r6, r1
  FFF2F48F  754246            mov.l   #46h, r2 ; 'F'
  FFF2F492  EFF3              mov.l   r15, r3
  FFF2F494  39FD2F            bsr.w   sub_FFF32491  ; XREF OUT: 0xFFF32491:sub_FFF32491
  FFF2F497  2E32              bra.b   loc_FFF2F4C9  ; XREF OUT: 0xFFF2F4C9:loc_FFF2F4C9
  FFF2F499  6682              mov.l   #8, r2
  FFF2F49B  EFF3              mov.l   r15, r3
  FFF2F49D  39F42F            bsr.w   sub_FFF32491  ; XREF OUT: 0xFFF32491:sub_FFF32491
  FFF2F4A0  3F6601            rtsd    #4, r6-r6
  FFF2F4A3  71630A            add     #0Ah, r6, r3
  FFF2F4A6  EF61              mov.l   r6, r1
  FFF2F4A8  66A2              mov.l   #0Ah, r2
  FFF2F4AA  EFF4              mov.l   r15, r4
  FFF2F4AC  39EE31            bsr.w   sub_FFF3269A  ; XREF OUT: 0xFFF3269A:sub_FFF3269A
  FFF2F4AF  3F6601            rtsd    #4, r6-r6
  FFF2F4B2  EF63              mov.l   r6, r3
  FFF2F4B4  716101            add     #1, r6, r1
  FFF2F4B7  754246            mov.l   #46h, r2 ; 'F'
  FFF2F4BA  392133            bsr.w   sub_FFF327DB  ; XREF OUT: 0xFFF327DB:sub_FFF327DB
  FFF2F4BD  3F6601            rtsd    #4, r6-r6
  FFF2F4C0  716101            add     #1, r6, r1
  FFF2F4C3  754246            mov.l   #46h, r2 ; 'F'
  FFF2F4C6  39EB33            bsr.w   sub_FFF328B1  ; XREF OUT: 0xFFF328B1:sub_FFF328B1
loc_FFF2F4C9:
  ; XREF IN: 0xFFF2F43B(Code_Near_Jump), 0xFFF2F447(Code_Near_Jump), 0xFFF2F453(Code_Near_Jump), 0xFFF2F45E(Code_Near_Jump), 0xFFF2F469(Code_Near_Jump), 0xFFF2F474(Code_Near_Jump), 0xFFF2F47F(Code_Near_Jump), 0xFFF2F48A(Code_Near_Jump), ... (+1)
  FFF2F4C9  F86401            mov.b   #1, [r6]
loc_FFF2F4CC:
  ; XREF IN: 0xFFF2F410(Code_Near_Jump)
  FFF2F4CC  3F6601            rtsd    #4, r6-r6
