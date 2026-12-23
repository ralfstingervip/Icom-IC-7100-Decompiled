; ============================================================================
; Function: sub_FFF77924
; Address:  0xFFF77924 - 0xFFF77A28 (size=260 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF720FF (sub_FFF720B5) [Code_Near_Call]
;   <- 0xFFF7312A (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF73885 (sub_FFF737F4) [Code_Near_Call]
;   <- 0xFFF73A0F (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF745D4 (sub_FFF745AD) [Code_Near_Call]
;   <- 0xFFF7492D (sub_FFF748B9) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF7704D (sub_FFF7704D) [Code_Near_Call]
;   -> 0xFFF778DB (sub_FFF778DB) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
; ============================================================================

sub_FFF77924:
  ; XREF IN: 0xFFF720FF(Code_Near_Call), 0xFFF7312A(Code_Near_Call), 0xFFF73885(Code_Near_Call), 0xFFF73A0F(Code_Near_Call), 0xFFF745D4(Code_Near_Call), 0xFFF7492D(Code_Near_Call)
  FFF77924  6E6D              pushm   r6-r13
  FFF77926  ED0D09            mov.l   arg_0[sp], r13
  FFF77929  7823              bset    #2, r3
  FFF7792B  EF48              mov.l   r4, r8
  FFF7792D  EF19              mov.l   r1, r9
  FFF7792F  EF37              mov.l   r3, r7
  FFF77931  7EAD              push.l  r13
  FFF77933  391AF7            bsr.w   sub_FFF7704D  ; XREF OUT: 0xFFF7704D:sub_FFF7704D
  FFF77936  6240              add     #4, sp
  FFF77938  711600            add     #0, r1, r6
  FFF7793B  3AE700            beq.w   loc_FFF77A22  ; XREF OUT: 0xFFF77A22:loc_FFF77A22
  FFF7793E  7606F3B9          cmp     #-460Dh, r6
  FFF77942  3BDB00            bne.w   loc_FFF77A1D  ; XREF OUT: 0xFFF77A1D:loc_FFF77A1D
  FFF77945  ECDA              mov.l   [r13], r10
  FFF77947  FB32207FF8FF      mov.l   #byte_FFF87F20, r3; BE32 data -> 0xFFF9F9FC  ; XREF OUT: 0xFFF87F20:byte_FFF87F20
  FFF7794D  ECA5              mov.l   [r10], r5
  FFF7794F  6A85              shar    #8, r5
  FFF77951  5B54              movu.b  r5, r4
  FFF77953  FDC345            shll    #3, r4, r5
  FFF77956  4B53              add     r5, r3
  FFF77958  6104              cmp     #0, r4
  FFF7795A  2805              bge.b   loc_FFF7795F  ; XREF OUT: 0xFFF7795F:loc_FFF7795F
  FFF7795C  38AE00            bra.w   loc_FFF77A0A  ; XREF OUT: 0xFFF77A0A:loc_FFF77A0A
loc_FFF7795F:
  ; XREF IN: 0xFFF7795A(Code_Near_Jump)
  FFF7795F  FB22307FF8FF      mov.l   #unk_FFF87F30, r2  ; XREF OUT: 0xFFF87F30:unk_FFF87F30
  FFF77965  068424            cmp     [r2].l, r4
  FFF77968  2905              blt.b   loc_FFF7796D  ; XREF OUT: 0xFFF7796D:loc_FFF7796D
  FFF7796A  38A000            bra.w   loc_FFF77A0A  ; XREF OUT: 0xFFF77A0A:loc_FFF77A0A
loc_FFF7796D:
  ; XREF IN: 0xFFF77968(Code_Near_Jump)
  FFF7796D  ED3C01            mov.l   4[r3], r12
  FFF77970  610C              cmp     #0, r12
  FFF77972  3A9800            beq.w   loc_FFF77A0A  ; XREF OUT: 0xFFF77A0A:loc_FFF77A0A
  FFF77975  7C07              btst    #0, r7
  FFF77977  10                beq.s   loc_FFF7797F  ; XREF OUT: 0xFFF7797F:loc_FFF7797F
  FFF77978  599445            movu.b  45h[r9], r4
  FFF7797B  ED9512            mov.l   48h[r9], r5
  FFF7797E  0F                bra.s   loc_FFF77985  ; XREF OUT: 0xFFF77985:loc_FFF77985
loc_FFF7797F:
  ; XREF IN: 0xFFF77977(Code_Near_Jump)
  FFF7797F  599446            movu.b  46h[r9], r4
  FFF77982  ED9513            mov.l   4Ch[r9], r5
loc_FFF77985:
  ; XREF IN: 0xFFF7797E(Code_Near_Jump)
  FFF77985  599344            movu.b  44h[r9], r3
  FFF77988  EDA604            mov.l   10h[r10], r6
  FFF7798B  4334              sub     r3, r4
  FFF7798D  FD6246            shll    r4, r6
  FFF77990  6614              mov.l   #1, r4
  FFF77992  FD6035            shlr    r3, r5
  FFF77995  FD6234            shll    r3, r4
  FFF77998  4B56              add     r5, r6
  FFF7799A  FF2B48            add     r4, r8, r11
  FFF7799D  ED950F            mov.l   3Ch[r9], r5
  FFF779A0  601B              sub     #1, r11
  FFF779A2  FD603B            shlr    r3, r11
  FFF779A5  6105              cmp     #0, r5
  FFF779A7  11                beq.s   loc_FFF779B0  ; XREF OUT: 0xFFF779B0:loc_FFF779B0
  FFF779A8  4765              cmp     r6, r5
  FFF779AA  2406              bgtu.b  loc_FFF779B0  ; XREF OUT: 0xFFF779B0:loc_FFF779B0
  FFF779AC  6606              mov.l   #0, r6
  FFF779AE  2E60              bra.b   loc_FFF77A0E  ; XREF OUT: 0xFFF77A0E:loc_FFF77A0E
loc_FFF779B0:
  ; XREF IN: 0xFFF779A7(Code_Near_Jump), 0xFFF779AA(Code_Near_Jump)
  FFF779B0  06899610          add     40h[r9].l, r6
  FFF779B4  6614              mov.l   #1, r4
  FFF779B6  EF91              mov.l   r9, r1
  FFF779B8  EF62              mov.l   r6, r2
  FFF779BA  EFB3              mov.l   r11, r3
  FFF779BC  391FFF            bsr.w   sub_FFF778DB  ; XREF OUT: 0xFFF778DB:sub_FFF778DB
  FFF779BF  6101              cmp     #0, r1
  FFF779C1  213F              bne.b   loc_FFF77A00  ; XREF OUT: 0xFFF77A00:loc_FFF77A00
loc_FFF779C3:
  ; XREF IN: 0xFFF779FE(Code_Near_Jump)
  FFF779C3  FBF2EC2B0000      mov.l   #byte_2BEC, r15  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF779C9  ECF8              mov.l   [r15], r8
  FFF779CB  EC81              mov.l   [r8], r1
  FFF779CD  057E2B00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF779D1  EDC502            mov.l   8[r12], r5
  FFF779D4  7EAB              push.l  r11
  FFF779D6  EDA406            mov.l   18h[r10], r4
  FFF779D9  ECA2              mov.l   [r10], r2
  FFF779DB  ED910E            mov.l   38h[r9], r1
  FFF779DE  EF63              mov.l   r6, r3
  FFF779E0  7F15              jsr     r5
  FFF779E2  6240              add     #4, sp
  FFF779E4  EF17              mov.l   r1, r7
  FFF779E6  EC81              mov.l   [r8], r1
  FFF779E8  054D2B00          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF779EC  47B7              cmp     r11, r7
  FFF779EE  2017              beq.b   loc_FFF77A05  ; XREF OUT: 0xFFF77A05:loc_FFF77A05
  FFF779F0  754411            mov.l   #11h, r4
  FFF779F3  EF91              mov.l   r9, r1
  FFF779F5  EF62              mov.l   r6, r2
  FFF779F7  EFB3              mov.l   r11, r3
  FFF779F9  39E2FE            bsr.w   sub_FFF778DB  ; XREF OUT: 0xFFF778DB:sub_FFF778DB
  FFF779FC  6101              cmp     #0, r1
  FFF779FE  20C5              beq.b   loc_FFF779C3  ; XREF OUT: 0xFFF779C3:loc_FFF779C3
loc_FFF77A00:
  ; XREF IN: 0xFFF779C1(Code_Near_Jump)
  FFF77A00  FB6AFFB9          mov.l   #-4601h, r6
  FFF77A04  0A                bra.s   loc_FFF77A0E  ; XREF OUT: 0xFFF77A0E:loc_FFF77A0E
loc_FFF77A05:
  ; XREF IN: 0xFFF779EE(Code_Near_Jump)
  FFF77A05  F1A808            bclr    #0, 8[r10].b
  FFF77A08  2E1A              bra.b   loc_FFF77A22  ; XREF OUT: 0xFFF77A22:loc_FFF77A22
loc_FFF77A0A:
  ; XREF IN: 0xFFF7795C(Code_Near_Jump), 0xFFF7796A(Code_Near_Jump), 0xFFF77972(Code_Near_Jump)
  FFF77A0A  FB6AFAB9          mov.l   #-4606h, r6
loc_FFF77A0E:
  ; XREF IN: 0xFFF779AE(Code_Near_Jump), 0xFFF77A04(Code_Near_Jump)
  FFF77A0E  F1A808            bclr    #0, 8[r10].b
  FFF77A11  F8A6FF            mov.l   #-1, [r10]
  FFF77A14  EFD1              mov.l   r13, r1
  FFF77A16  39D7F8            bsr.w   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
  FFF77A19  F9D60200          mov.l   #0, 8[r13]
loc_FFF77A1D:
  ; XREF IN: 0xFFF77942(Code_Near_Jump)
  FFF77A1D  EF61              mov.l   r6, r1
  FFF77A1F  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF77A22:
  ; XREF IN: 0xFFF7793B(Code_Near_Jump), 0xFFF77A08(Code_Near_Jump)
  FFF77A22  EDD102            mov.l   8[r13], r1
  FFF77A25  3F6D08            rtsd    #20h, r6-r13
