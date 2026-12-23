; ============================================================================
; Function: sub_FFF798F3
; Address:  0xFFF798F3 - 0xFFF799CF (size=220 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF79A0D (sub_FFF799CF) [Code_Near_Call]
;   <- 0xFFF79A31 (sub_FFF799CF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7A57D (sub_FFF7A57D) [Code_Near_Call]
;   -> 0xFFF7724A (sub_FFF7724A) [Code_Near_Call]
; ============================================================================

sub_FFF798F3:
  ; XREF IN: 0xFFF79A0D(Code_Near_Call), 0xFFF79A31(Code_Near_Call)
  FFF798F3  6E6D              pushm   r6-r13
  FFF798F5  7100E0            add     #-20h, sp, sp
  FFF798F8  EF2C              mov.l   r2, r12
  FFF798FA  6442              and     #4, r2
  FFF798FC  A182              mov.l   r2, 20h+var_8[sp]
  FFF798FE  A10C              mov.l   r4, 20h+var_C[sp]
  FFF79900  EF3D              mov.l   r3, r13
  FFF79902  6609              mov.l   #0, r9
  FFF79904  EC17              mov.l   [r1], r7
  FFF79906  38BF00            bra.w   loc_FFF799C5  ; XREF OUT: 0xFFF799C5:loc_FFF799C5
loc_FFF79909:
  ; XREF IN: 0xFFF799C7(Code_Near_Jump)
  FFF79909  A87D              mov.l   4[r7], r5
  FFF7990B  E5700707          mov.l   1Ch[r7], 20h+var_4[sp]
  FFF7990F  6105              cmp     #0, r5
  FFF79911  3BB200            bne.w   loc_FFF799C3  ; XREF OUT: 0xFFF799C3:loc_FFF799C3
  FFF79914  B975              movu.w  8[r7], r5
  FFF79916  7CB5              btst    #0Bh, r5
  FFF79918  210F              bne.b   loc_FFF79927  ; XREF OUT: 0xFFF79927:loc_FFF79927
  FFF7991A  ED0E06            mov.l   20h+var_8[sp], r14
  FFF7991D  610E              cmp     #0, r14
  FFF7991F  3AA400            beq.w   loc_FFF799C3  ; XREF OUT: 0xFFF799C3:loc_FFF799C3
  FFF79922  7CA5              btst    #0Ah, r5
  FFF79924  3A9F00            beq.w   loc_FFF799C3  ; XREF OUT: 0xFFF799C3:loc_FFF799C3
loc_FFF79927:
  ; XREF IN: 0xFFF79918(Code_Near_Jump)
  FFF79927  610D              cmp     #0, r13
  FFF79929  2908              blt.b   loc_FFF79931  ; XREF OUT: 0xFFF79931:loc_FFF79931
  FFF7992B  06847D            cmp     [r7].l, r13
  FFF7992E  3B9500            bne.w   loc_FFF799C3  ; XREF OUT: 0xFFF799C3:loc_FFF799C3
loc_FFF79931:
  ; XREF IN: 0xFFF79929(Code_Near_Jump)
  FFF79931  ED0F05            mov.l   20h+var_C[sp], r15
  FFF79934  750FFF            cmp     #-1, r15
  FFF79937  10                beq.s   loc_FFF7993F  ; XREF OUT: 0xFFF7993F:loc_FFF7993F
  FFF79938  06857F04          cmp     10h[r7].l, r15
  FFF7993C  3B8700            bne.w   loc_FFF799C3  ; XREF OUT: 0xFFF799C3:loc_FFF799C3
loc_FFF7993F:
  ; XREF IN: 0xFFF79937(Code_Near_Jump)
  FFF7993F  EFCB              mov.l   r12, r11
  FFF79941  754814            mov.l   #14h, r8
  FFF79944  641B              and     #1, r11
  FFF79946  16                beq.s   loc_FFF7994C  ; XREF OUT: 0xFFF7994C:loc_FFF7994C
  FFF79947  A97D              mov.l   14h[r7], r5
  FFF79949  715814            add     #14h, r5, r8
loc_FFF7994C:
  ; XREF IN: 0xFFF79946(Code_Near_Jump)
  FFF7994C  ED0E12            mov.l   20h+arg_4[sp], r14
  FFF7994F  FF2A98            add     r9, r8, r10
  FFF79952  47EA              cmp     r14, r10
  FFF79954  2466              bgtu.b  loc_FFF799BA  ; XREF OUT: 0xFFF799BA:loc_FFF799BA
  FFF79956  E070              mov.l   [r7], 20h+var_20[sp]
  FFF79958  E5700401          mov.l   10h[r7], 20h+var_1C[sp]
  FFF7995C  E5700504          mov.l   14h[r7], 20h+var_10[sp]
  FFF79960  B975              movu.w  8[r7], r5
  FFF79962  7C05              btst    #0, r5
  FFF79964  2013              beq.b   loc_FFF79977  ; XREF OUT: 0xFFF79977:loc_FFF79977
  FFF79966  3C0801            mov.b   #1, 20h+var_18[sp]
  FFF79969  A8FD              mov.l   0Ch[r7], r5
  FFF7996B  C5504509          mov.b   45h[r5], 20h+var_17[sp]
  FFF7996F  A8FD              mov.l   0Ch[r7], r5
  FFF79971  E5501203          mov.l   48h[r5], 20h+var_14[sp]
  FFF79975  2E11              bra.b   loc_FFF79986  ; XREF OUT: 0xFFF79986:loc_FFF79986
loc_FFF79977:
  ; XREF IN: 0xFFF79964(Code_Near_Jump)
  FFF79977  3C0802            mov.b   #2, 20h+var_18[sp]
  FFF7997A  A8FD              mov.l   0Ch[r7], r5
  FFF7997C  C5504609          mov.b   46h[r5], 20h+var_17[sp]
  FFF79980  A8FC              mov.l   0Ch[r7], r4
  FFF79982  E5401303          mov.l   4Ch[r4], 20h+var_14[sp]
loc_FFF79986:
  ; XREF IN: 0xFFF79975(Code_Near_Jump)
  FFF79986  AC09              mov.l   20h+arg_0[sp], r1
  FFF79988  EF02              mov.l   sp, r2
  FFF7998A  754314            mov.l   #14h, r3
  FFF7998D  05F00B00          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF79991  EF16              mov.l   r1, r6
  FFF79993  610B              cmp     #0, r11
  FFF79995  2011              beq.b   loc_FFF799A6  ; XREF OUT: 0xFFF799A6:loc_FFF799A6
  FFF79997  AC0D              mov.l   20h+arg_0[sp], r5
  FFF79999  A97B              mov.l   14h[r7], r3
  FFF7999B  A9F2              mov.l   18h[r7], r2
  FFF7999D  715114            add     #14h, r5, r1
  FFF799A0  05DD0B00          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF799A4  4B16              add     r1, r6
loc_FFF799A6:
  ; XREF IN: 0xFFF79995(Code_Near_Jump)
  FFF799A6  4786              cmp     r8, r6
  FFF799A8  2112              bne.b   loc_FFF799BA  ; XREF OUT: 0xFFF799BA:loc_FFF799BA
  FFF799AA  AC0E              mov.l   20h+arg_0[sp], r6
  FFF799AC  EFA9              mov.l   r10, r9
  FFF799AE  4B86              add     r8, r6
  FFF799B0  A40E              mov.l   r6, 20h+arg_0[sp]
  FFF799B2  7C1C              btst    #1, r12
  FFF799B4  16                beq.s   loc_FFF799BA  ; XREF OUT: 0xFFF799BA:loc_FFF799BA
  FFF799B5  EF71              mov.l   r7, r1
  FFF799B7  3993D8            bsr.w   sub_FFF7724A  ; XREF OUT: 0xFFF7724A:sub_FFF7724A
loc_FFF799BA:
  ; XREF IN: 0xFFF79954(Code_Near_Jump), 0xFFF799A8(Code_Near_Jump), 0xFFF799B4(Code_Near_Jump)
  FFF799BA  ED0E13            mov.l   20h+arg_8[sp], r14
  FFF799BD  ECE5              mov.l   [r14], r5
  FFF799BF  4B85              add     r8, r5
  FFF799C1  E3E5              mov.l   r5, [r14]
loc_FFF799C3:
  ; XREF IN: 0xFFF79911(Code_Near_Jump), 0xFFF7991F(Code_Near_Jump), 0xFFF79924(Code_Near_Jump), 0xFFF7992E(Code_Near_Jump), 0xFFF7993C(Code_Near_Jump)
  FFF799C3  A98F              mov.l   20h+var_4[sp], r7
loc_FFF799C5:
  ; XREF IN: 0xFFF79906(Code_Near_Jump)
  FFF799C5  6107              cmp     #0, r7
  FFF799C7  3B42FF            bne.w   loc_FFF79909  ; XREF OUT: 0xFFF79909:loc_FFF79909
  FFF799CA  EF91              mov.l   r9, r1
  FFF799CC  3F6D10            rtsd    #40h, r6-r13
