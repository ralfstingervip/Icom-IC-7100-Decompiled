; ============================================================================
; Function: sub_FFF0B2CD
; Address:  0xFFF0B2CD - 0xFFF0B3EB (size=286 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0B5A3 (sub_FFF0B55D) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF3F3F3 (sub_FFF3F3F3) [Code_Near_Call]
;   -> 0xFFF0AAC6 (sub_FFF0AAC6) [Code_Near_Call]
;   -> 0xFFF0AAF5 (sub_FFF0AAF5) [Code_Near_Call]
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF4A8FB (sub_FFF4A8FB) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Call]
; ============================================================================

sub_FFF0B2CD:
  ; XREF IN: 0xFFF0B5A3(Code_Near_Call)
  FFF0B2CD  6E67              pushm   r6-r7
  FFF0B2CF  5F33              movu.w  r3, r3
  FFF0B2D1  EF35              mov.l   r3, r5
  FFF0B2D3  FB42585BF8FF      mov.l   #unk_FFF85B58, r4  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF0B2D9  751524            mul     #24h, r5 ; '$'
  FFF0B2DC  4B54              add     r5, r4
  FFF0B2DE  5B22              movu.b  r2, r2
  FFF0B2E0  EF16              mov.l   r1, r6
  FFF0B2E2  EC4F              mov.l   [r4], r15
  FFF0B2E4  6142              cmp     #4, r2
  FFF0B2E6  2011              beq.b   loc_FFF0B2F7  ; XREF OUT: 0xFFF0B2F7:loc_FFF0B2F7
  FFF0B2E8  6152              cmp     #5, r2
  FFF0B2EA  202B              beq.b   loc_FFF0B315  ; XREF OUT: 0xFFF0B315:loc_FFF0B315
  FFF0B2EC  6172              cmp     #7, r2
  FFF0B2EE  2033              beq.b   loc_FFF0B321  ; XREF OUT: 0xFFF0B321:loc_FFF0B321
  FFF0B2F0  61D2              cmp     #0Dh, r2
  FFF0B2F2  204F              beq.b   loc_FFF0B341  ; XREF OUT: 0xFFF0B341:loc_FFF0B341
  FFF0B2F4  38F200            bra.w   loc_FFF0B3E6  ; XREF OUT: 0xFFF0B3E6:loc_FFF0B3E6
loc_FFF0B2F7:
  ; XREF IN: 0xFFF0B2E6(Code_Near_Jump)
  FFF0B2F7  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0B2FD  F457              btst    #7, [r5].b
  FFF0B2FF  12                beq.s   loc_FFF0B309  ; XREF OUT: 0xFFF0B309:loc_FFF0B309
  FFF0B300  7545FF            mov.l   #-1, r5
  FFF0B303  FD2065            mov.b   r5, [r6+]
  FFF0B306  38E000            bra.w   loc_FFF0B3E6  ; XREF OUT: 0xFFF0B3E6:loc_FFF0B3E6
loc_FFF0B309:
  ; XREF IN: 0xFFF0B2FF(Code_Near_Jump)
  FFF0B309  05EA4003          bsr.a   sub_FFF3F3F3  ; XREF OUT: 0xFFF3F3F3:sub_FFF3F3F3
  FFF0B30D  EF12              mov.l   r1, r2
  FFF0B30F  EF61              mov.l   r6, r1
  FFF0B311  39B5F7            bsr.w   sub_FFF0AAC6  ; XREF OUT: 0xFFF0AAC6:sub_FFF0AAC6
  FFF0B314  08                bra.s   loc_FFF0B31C  ; XREF OUT: 0xFFF0B31C:loc_FFF0B31C
loc_FFF0B315:
  ; XREF IN: 0xFFF0B2EA(Code_Near_Jump)
  FFF0B315  DCF2              mov.w   [r15], r2
  FFF0B317  EF61              mov.l   r6, r1
  FFF0B319  39DCF7            bsr.w   sub_FFF0AAF5  ; XREF OUT: 0xFFF0AAF5:sub_FFF0AAF5
loc_FFF0B31C:
  ; XREF IN: 0xFFF0B314(Code_Near_Jump)
  FFF0B31C  EF16              mov.l   r1, r6
  FFF0B31E  38C800            bra.w   loc_FFF0B3E6  ; XREF OUT: 0xFFF0B3E6:loc_FFF0B3E6
loc_FFF0B321:
  ; XREF IN: 0xFFF0B2EE(Code_Near_Jump)
  FFF0B321  B147              movu.b  4[r4], r7
  FFF0B323  61E3              cmp     #0Eh, r3
  FFF0B325  210F              bne.b   loc_FFF0B334  ; XREF OUT: 0xFFF0B334:loc_FFF0B334
  FFF0B327  FB225BC30000      mov.l   #byte_C35B, r2  ; XREF OUT: 0x0000C35B:byte_C35B
  FFF0B32D  EF61              mov.l   r6, r1
  FFF0B32F  EF73              mov.l   r7, r3
  FFF0B331  7F8F              smovf
  FFF0B333  09                bra.s   loc_FFF0B33C  ; XREF OUT: 0xFFF0B33C:loc_FFF0B33C
loc_FFF0B334:
  ; XREF IN: 0xFFF0B325(Code_Near_Jump)
  FFF0B334  EF61              mov.l   r6, r1
  FFF0B336  EFF2              mov.l   r15, r2
  FFF0B338  EF73              mov.l   r7, r3
  FFF0B33A  7F8F              smovf
loc_FFF0B33C:
  ; XREF IN: 0xFFF0B333(Code_Near_Jump)
  FFF0B33C  4B76              add     r7, r6
  FFF0B33E  38A800            bra.w   loc_FFF0B3E6  ; XREF OUT: 0xFFF0B3E6:loc_FFF0B3E6
loc_FFF0B341:
  ; XREF IN: 0xFFF0B2F2(Code_Near_Jump)
  FFF0B341  05DD7D03          bsr.a   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF0B345  FB727BD10000      mov.l   #byte_D17B, r7  ; XREF OUT: 0x0000D17B:byte_D17B
  FFF0B34B  5871              movu.b  [r7], r1
  FFF0B34D  057CF600          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0B351  FD2061            mov.b   r1, [r6+]
  FFF0B354  B07A              movu.b  1[r7], r2
  FFF0B356  6633              mov.l   #3, r3
  FFF0B358  6C82              shll    #8, r2
  FFF0B35A  497202            add     2[r7], r2
  FFF0B35D  63A2              mul     #0Ah, r2
  FFF0B35F  EF61              mov.l   r6, r1
  FFF0B361  05A9F600          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF0B365  B0FD              movu.b  3[r7], r5
  FFF0B367  6236              add     #3, r6
  FFF0B369  75554E            cmp     #4Eh, r5 ; 'N'
  FFF0B36C  1C                bne.s   loc_FFF0B370  ; XREF OUT: 0xFFF0B370:loc_FFF0B370
  FFF0B36D  6615              mov.l   #1, r5
  FFF0B36F  0B                bra.s   loc_FFF0B372  ; XREF OUT: 0xFFF0B372:loc_FFF0B372
loc_FFF0B370:
  ; XREF IN: 0xFFF0B36C(Code_Near_Jump)
  FFF0B370  6605              mov.l   #0, r5
loc_FFF0B372:
  ; XREF IN: 0xFFF0B36F(Code_Near_Jump)
  FFF0B372  FD2065            mov.b   r5, [r6+]
  FFF0B375  FB727FD10000      mov.l   #byte_D17F, r7  ; XREF OUT: 0x0000D17F:byte_D17F
  FFF0B37B  5872              movu.b  [r7], r2
  FFF0B37D  EF61              mov.l   r6, r1
  FFF0B37F  0563F600          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF0B383  B07A              movu.b  1[r7], r2
  FFF0B385  6226              add     #2, r6
  FFF0B387  6C82              shll    #8, r2
  FFF0B389  497202            add     2[r7], r2
  FFF0B38C  63A2              mul     #0Ah, r2
  FFF0B38E  6633              mov.l   #3, r3
  FFF0B390  EF61              mov.l   r6, r1
  FFF0B392  0578F600          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF0B396  B0FD              movu.b  3[r7], r5
  FFF0B398  6236              add     #3, r6
  FFF0B39A  755545            cmp     #45h, r5 ; 'E'
  FFF0B39D  FCDB50            sceq.l  r5
  FFF0B3A0  FD2065            mov.b   r5, [r6+]
  FFF0B3A3  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF0B3A9  EE457B02          mov.l   9ECh[r4], r5
  FFF0B3AD  7405FFFFFF7F      cmp     #7FFFFFFFh, r5
  FFF0B3B3  210E              bne.b   loc_FFF0B3C1  ; XREF OUT: 0xFFF0B3C1:loc_FFF0B3C1
  FFF0B3B5  FB426581F9FF      mov.l   #(off_FFF98163+2), r4  ; XREF OUT: 0xFFF98165
  FFF0B3BB  E046              mov.l   [r4], [r6]
  FFF0B3BD  6246              add     #4, r6
  FFF0B3BF  2E23              bra.b   loc_FFF0B3E2  ; XREF OUT: 0xFFF0B3E2:loc_FFF0B3E2
loc_FFF0B3C1:
  ; XREF IN: 0xFFF0B3B3(Code_Near_Jump)
  FFF0B3C1  6105              cmp     #0, r5
  FFF0B3C3  2808              bge.b   loc_FFF0B3CB  ; XREF OUT: 0xFFF0B3CB:loc_FFF0B3CB
  FFF0B3C5  FC0751            neg     r5, r1
  FFF0B3C8  6617              mov.l   #1, r7
  FFF0B3CA  0D                bra.s   loc_FFF0B3CF  ; XREF OUT: 0xFFF0B3CF:loc_FFF0B3CF
loc_FFF0B3CB:
  ; XREF IN: 0xFFF0B3C3(Code_Near_Jump)
  FFF0B3CB  EF51              mov.l   r5, r1
  FFF0B3CD  6607              mov.l   #0, r7
loc_FFF0B3CF:
  ; XREF IN: 0xFFF0B3CA(Code_Near_Jump)
  FFF0B3CF  052CF503          bsr.a   sub_FFF4A8FB  ; XREF OUT: 0xFFF4A8FB:sub_FFF4A8FB
  FFF0B3D3  EF12              mov.l   r1, r2
  FFF0B3D5  6633              mov.l   #3, r3
  FFF0B3D7  EF61              mov.l   r6, r1
  FFF0B3D9  0531F600          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF0B3DD  6236              add     #3, r6
  FFF0B3DF  FD2067            mov.b   r7, [r6+]
loc_FFF0B3E2:
  ; XREF IN: 0xFFF0B3BF(Code_Near_Jump)
  FFF0B3E2  05577D03          bsr.a   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
loc_FFF0B3E6:
  ; XREF IN: 0xFFF0B2F4(Code_Near_Jump), 0xFFF0B306(Code_Near_Jump), 0xFFF0B31E(Code_Near_Jump), 0xFFF0B33E(Code_Near_Jump)
  FFF0B3E6  EF61              mov.l   r6, r1
  FFF0B3E8  3F6702            rtsd    #8, r6-r7
