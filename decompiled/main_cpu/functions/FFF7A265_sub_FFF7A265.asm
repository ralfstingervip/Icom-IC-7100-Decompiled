; ============================================================================
; Function: sub_FFF7A265
; Address:  0xFFF7A265 - 0xFFF7A315 (size=176 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF60ECC (sub_FFF60E76) [Code_Near_Call]
;   <- 0xFFF6113C (sub_FFF610AE) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF7A1B8 (sub_FFF7A1B8) [Code_Near_Call]
;   -> 0xFFF7A897 (sub_FFF7A897) [Code_Near_Call]
; ============================================================================

sub_FFF7A265:
  ; XREF IN: 0xFFF60ECC(Code_Near_Call), 0xFFF6113C(Code_Near_Call)
  FFF7A265  6E6A              pushm   r6-r10
  FFF7A267  7100F0            add     #-10h, sp, sp
  FFF7A26A  EF2A              mov.l   r2, r10
  FFF7A26C  0595DBFF          bsr.a   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF7A270  711800            add     #0, r1, r8
  FFF7A273  2805              bge.b   loc_FFF7A278  ; XREF OUT: 0xFFF7A278:loc_FFF7A278
  FFF7A275  389800            bra.w   loc_FFF7A30D  ; XREF OUT: 0xFFF7A30D:loc_FFF7A30D
loc_FFF7A278:
  ; XREF IN: 0xFFF7A273(Code_Near_Jump)
  FFF7A278  FDA485            shar    #4, r8, r5
  FFF7A27B  64F5              and     #0Fh, r5
  FFF7A27D  FB1AFAB9          mov.l   #-4606h, r1
  FFF7A281  61F5              cmp     #0Fh, r5
  FFF7A283  3B8F00            bne.w   loc_FFF7A312  ; XREF OUT: 0xFFF7A312:loc_FFF7A312
  FFF7A286  FDA884            shar    #8, r8, r4
  FFF7A289  5B44              movu.b  r4, r4
  FFF7A28B  FB52247FF8FF      mov.l   #byte_FFF87F24, r5; BE32 data -> 0xFFF87F44  ; XREF OUT: 0xFFF87F24:byte_FFF87F24
  FFF7A291  6C34              shll    #3, r4
  FFF7A293  4B45              add     r4, r5
  FFF7A295  EC59              mov.l   [r5], r9
  FFF7A297  EC9F              mov.l   [r9], r15
  FFF7A299  7EA0              push.l  sp
  FFF7A29B  710508            add     #14h+var_C, sp, r5
  FFF7A29E  7EA5              push.l  r5
  FFF7A2A0  710410            add     #18h+var_8, sp, r4
  FFF7A2A3  710314            add     #18h+var_4, sp, r3
  FFF7A2A6  6602              mov.l   #0, r2
  FFF7A2A8  EF81              mov.l   r8, r1
  FFF7A2AA  7F1F              jsr     r15
  FFF7A2AC  6280              add     #8, sp
  FFF7A2AE  711600            add     #0, r1, r6
  FFF7A2B1  2157              bne.b   loc_FFF7A308  ; XREF OUT: 0xFFF7A308:loc_FFF7A308
  FFF7A2B3  FB727C320100      mov.l   #byte_1327C, r7  ; XREF OUT: 0x0001327C:byte_1327C
  FFF7A2B9  6107              cmp     #0, r7
  FFF7A2BB  2040              beq.b   loc_FFF7A2FB  ; XREF OUT: 0xFFF7A2FB:loc_FFF7A2FB
  FFF7A2BD  6614              mov.l   #1, r4
  FFF7A2BF  ED9502            mov.l   8[r9], r5
  FFF7A2C2  7EA4              push.l  r4
  FFF7A2C4  A88B              mov.l   14h+var_8[sp], r3
  FFF7A2C6  A901              mov.l   14h+var_4[sp], r1
  FFF7A2C8  EF82              mov.l   r8, r2
  FFF7A2CA  EF74              mov.l   r7, r4
  FFF7A2CC  7F15              jsr     r5
  FFF7A2CE  6240              add     #4, sp
  FFF7A2D0  6111              cmp     #1, r1
  FFF7A2D2  211E              bne.b   loc_FFF7A2F0  ; XREF OUT: 0xFFF7A2F0:loc_FFF7A2F0
  FFF7A2D4  EFA2              mov.l   r10, r2
  FFF7A2D6  EF71              mov.l   r7, r1
  FFF7A2D8  05E0FEFF          bsr.a   sub_FFF7A1B8  ; XREF OUT: 0xFFF7A1B8:sub_FFF7A1B8
  FFF7A2DC  6605              mov.l   #0, r5
  FFF7A2DE  6101              cmp     #0, r1
  FFF7A2E0  200D              beq.b   loc_FFF7A2ED  ; XREF OUT: 0xFFF7A2ED:loc_FFF7A2ED
  FFF7A2E2  FB5AF3B9          mov.l   #-460Dh, r5
  FFF7A2E6  6111              cmp     #1, r1
  FFF7A2E8  1D                bne.s   loc_FFF7A2ED  ; XREF OUT: 0xFFF7A2ED:loc_FFF7A2ED
  FFF7A2E9  FB5AFDB9          mov.l   #-4603h, r5
loc_FFF7A2ED:
  ; XREF IN: 0xFFF7A2E0(Code_Near_Jump), 0xFFF7A2E8(Code_Near_Jump)
  FFF7A2ED  EF56              mov.l   r5, r6
  FFF7A2EF  0D                bra.s   loc_FFF7A2F4  ; XREF OUT: 0xFFF7A2F4:loc_FFF7A2F4
loc_FFF7A2F0:
  ; XREF IN: 0xFFF7A2D2(Code_Near_Jump)
  FFF7A2F0  FB6AFFB9          mov.l   #-4601h, r6
loc_FFF7A2F4:
  ; XREF IN: 0xFFF7A2EF(Code_Near_Jump)
  FFF7A2F4  EF71              mov.l   r7, r1
  FFF7A2F6  05A10500          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
  FFF7A2FA  0D                bra.s   loc_FFF7A2FF  ; XREF OUT: 0xFFF7A2FF:loc_FFF7A2FF
loc_FFF7A2FB:
  ; XREF IN: 0xFFF7A2BB(Code_Near_Jump)
  FFF7A2FB  FB6AFCB9          mov.l   #-4604h, r6
loc_FFF7A2FF:
  ; XREF IN: 0xFFF7A2FA(Code_Near_Jump)
  FFF7A2FF  ED9501            mov.l   4[r9], r5
  FFF7A302  A889              mov.l   10h+var_4[sp], r1
  FFF7A304  EF82              mov.l   r8, r2
  FFF7A306  7F15              jsr     r5
loc_FFF7A308:
  ; XREF IN: 0xFFF7A2B1(Code_Near_Jump)
  FFF7A308  EF61              mov.l   r6, r1
  FFF7A30A  3F6A09            rtsd    #24h, r6-r10 ; '$'
loc_FFF7A30D:
  ; XREF IN: 0xFFF7A275(Code_Near_Jump)
  FFF7A30D  EF81              mov.l   r8, r1
  FFF7A30F  3F6A09            rtsd    #24h, r6-r10 ; '$'
loc_FFF7A312:
  ; XREF IN: 0xFFF7A283(Code_Near_Jump)
  FFF7A312  3F6A09            rtsd    #24h, r6-r10
