; ============================================================================
; Function: sub_FFF748B9
; Address:  0xFFF748B9 - 0xFFF749E0 (size=295 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF74D12 (sub_FFF74BA4) [Code_Near_Call]
;   <- 0xFFF74E92 (sub_FFF74BA4) [Code_Near_Call]
;   <- 0xFFF75358 (sub_FFF75337) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF7A5B1 (sub_FFF7A5B1) [Code_Near_Call]
;   -> 0xFFF72771 (sub_FFF72771) [Code_Near_Call]
;   -> 0xFFF74874 (sub_FFF74874) [Code_Near_Call]
;   -> 0xFFF77924 (sub_FFF77924) [Code_Near_Call]
;   -> 0xFFF77385 (sub_FFF77385) [Code_Near_Call]
;   -> 0xFFF773A0 (sub_FFF773A0) [Code_Near_Call]
;   -> 0xFFF7736E (sub_FFF7736E) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
; ============================================================================

sub_FFF748B9:
  ; XREF IN: 0xFFF74D12(Code_Near_Call), 0xFFF74E92(Code_Near_Call), 0xFFF75358(Code_Near_Call)
  FFF748B9  6E6D              pushm   r6-r13
  FFF748BB  7100E0            add     #-20h, sp, sp
  FFF748BE  ED1D0D            mov.l   34h[r1], r13
  FFF748C1  71161C            add     #1Ch, r1, r6
  FFF748C4  EF18              mov.l   r1, r8
  FFF748C6  EF61              mov.l   r6, r1
  FFF748C8  A10C              mov.l   r4, 20h+var_C[sp]
  FFF748CA  EF3B              mov.l   r3, r11
  FFF748CC  EF2A              mov.l   r2, r10
  FFF748CE  EDDC1E            mov.l   78h[r13], r12
  FFF748D1  05E05C00          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF748D5  E5880708          mov.l   1Ch[r8], 20h[r8]
  FFF748D9  5D8501            movu.w  2[r8], r5
  FFF748DC  6609              mov.l   #0, r9
  FFF748DE  6565              or      #6, r5
  FFF748E0  D78501            mov.w   r5, 2[r8]
  FFF748E3  E70901            mov.l   r9, 20h+var_1C[sp]
  FFF748E6  A18E              mov.l   r6, 20h+var_4[sp]
  FFF748E8  A180              mov.l   sp, 20h+var_8[sp]
loc_FFF748EA:
  ; XREF IN: 0xFFF749CB(Code_Near_Jump)
  FFF748EA  06850905          cmp     20h+var_C[sp].l, r9
  FFF748EE  2905              blt.b   loc_FFF748F3  ; XREF OUT: 0xFFF748F3:loc_FFF748F3
  FFF748F0  38E700            bra.w   loc_FFF749D7  ; XREF OUT: 0xFFF749D7:loc_FFF749D7
loc_FFF748F3:
  ; XREF IN: 0xFFF748EE(Code_Near_Jump)
  FFF748F3  EDC51E            mov.l   78h[r12], r5
  FFF748F6  EFA7              mov.l   r10, r7
  FFF748F8  FD6057            shlr    r5, r7
  FFF748FB  A983              mov.l   20h+var_8[sp], r3
  FFF748FD  EF81              mov.l   r8, r1
  FFF748FF  EF72              mov.l   r7, r2
  FFF74901  3970DE            bsr.w   sub_FFF72771  ; XREF OUT: 0xFFF72771:sub_FFF72771
  FFF74904  711600            add     #0, r1, r6
  FFF74907  2805              bge.b   loc_FFF7490C  ; XREF OUT: 0xFFF7490C:loc_FFF7490C
  FFF74909  38C500            bra.w   loc_FFF749CE  ; XREF OUT: 0xFFF749CE:loc_FFF749CE
loc_FFF7490C:
  ; XREF IN: 0xFFF74907(Code_Near_Jump)
  FFF7490C  EC02              mov.l   20h+var_20[sp], r2
  FFF7490E  7502FF            cmp     #-1, r2
  FFF74911  2110              bne.b   loc_FFF74921  ; XREF OUT: 0xFFF74921:loc_FFF74921
  FFF74913  A984              mov.l   20h+var_8[sp], r4
  FFF74915  EF81              mov.l   r8, r1
  FFF74917  710304            add     #20h+var_1C, sp, r3
  FFF7491A  EF72              mov.l   r7, r2
  FFF7491C  3958FF            bsr.w   sub_FFF74874  ; XREF OUT: 0xFFF74874:sub_FFF74874
  FFF7491F  2E14              bra.b   loc_FFF74933  ; XREF OUT: 0xFFF74933:loc_FFF74933
loc_FFF74921:
  ; XREF IN: 0xFFF74911(Code_Near_Jump)
  FFF74921  710E04            add     #20h+var_1C, sp, r14
  FFF74924  7EAE              push.l  r14
  FFF74926  EDC422            mov.l   88h[r12], r4
  FFF74929  6623              mov.l   #2, r3
  FFF7492B  EFD1              mov.l   r13, r1
  FFF7492D  05F72F00          bsr.a   sub_FFF77924  ; XREF OUT: 0xFFF77924:sub_FFF77924
  FFF74931  6240              add     #4, sp
loc_FFF74933:
  ; XREF IN: 0xFFF7491F(Code_Near_Jump)
  FFF74933  6101              cmp     #0, r1
  FFF74935  2A0E              bgt.b   loc_FFF74943  ; XREF OUT: 0xFFF74943:loc_FFF74943
  FFF74937  EF16              mov.l   r1, r6
  FFF74939  6101              cmp     #0, r1
  FFF7493B  214D              bne.b   loc_FFF74988  ; XREF OUT: 0xFFF74988:loc_FFF74988
  FFF7493D  FB6AEFB9          mov.l   #-4611h, r6
  FFF74941  2E47              bra.b   loc_FFF74988  ; XREF OUT: 0xFFF74988:loc_FFF74988
loc_FFF74943:
  ; XREF IN: 0xFFF74935(Code_Near_Jump)
  FFF74943  EDC522            mov.l   88h[r12], r5
  FFF74946  7156FF            add     #-1, r5, r6
  FFF74949  53A6              and     r10, r6
  FFF7494B  FF0561            sub     r6, r1, r5
  FFF7494E  6105              cmp     #0, r5
  FFF74950  2A08              bgt.b   loc_FFF74958  ; XREF OUT: 0xFFF74958:loc_FFF74958
  FFF74952  FB6AFDB9          mov.l   #-4603h, r6
  FFF74956  2E32              bra.b   loc_FFF74988  ; XREF OUT: 0xFFF74988:loc_FFF74988
loc_FFF74958:
  ; XREF IN: 0xFFF74950(Code_Near_Jump)
  FFF74958  A90F              mov.l   20h+var_C[sp], r7
  FFF7495A  710104            add     #20h+var_1C, sp, r1
  FFF7495D  4397              sub     r9, r7
  FFF7495F  FC1757            min     r5, r7
  FFF74962  05232A00          bsr.a   sub_FFF77385  ; XREF OUT: 0xFFF77385:sub_FFF77385
  FFF74966  A881              mov.l   20h+var_18[sp], r1
  FFF74968  ED0E11            mov.l   20h+arg_0[sp], r14
  FFF7496B  4B61              add     r6, r1
  FFF7496D  EFB2              mov.l   r11, r2
  FFF7496F  EF73              mov.l   r7, r3
  FFF74971  7F1E              jsr     r14
  FFF74973  EF16              mov.l   r1, r6
  FFF74975  710104            add     #20h+var_1C, sp, r1
  FFF74978  FB2A0004          mov.l   #400h, r2
  FFF7497C  05242A00          bsr.a   sub_FFF773A0  ; XREF OUT: 0xFFF773A0:sub_FFF773A0
  FFF74980  4776              cmp     r7, r6
  FFF74982  2017              beq.b   loc_FFF74999  ; XREF OUT: 0xFFF74999:loc_FFF74999
  FFF74984  FB6AFFB9          mov.l   #-4601h, r6
loc_FFF74988:
  ; XREF IN: 0xFFF7493B(Code_Near_Jump), 0xFFF74941(Code_Near_Jump), 0xFFF74956(Code_Near_Jump)
  FFF74988  710104            add     #20h+var_1C, sp, r1
  FFF7498B  6612              mov.l   #1, r2
  FFF7498D  05E12900          bsr.a   sub_FFF7736E  ; XREF OUT: 0xFFF7736E:sub_FFF7736E
  FFF74991  710104            add     #20h+var_1C, sp, r1
  FFF74994  39D2D6            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF74997  2E37              bra.b   loc_FFF749CE  ; XREF OUT: 0xFFF749CE:loc_FFF749CE
loc_FFF74999:
  ; XREF IN: 0xFFF74982(Code_Near_Jump)
  FFF74999  A989              mov.l   20h+var_4[sp], r1
  FFF7499B  4B7A              add     r7, r10
  FFF7499D  05145C00          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF749A1  E5880708          mov.l   1Ch[r8], 20h[r8]
  FFF749A5  5D8501            movu.w  2[r8], r5
  FFF749A8  ED0F12            mov.l   20h+arg_4[sp], r15
  FFF749AB  6565              or      #6, r5
  FFF749AD  D78501            mov.w   r5, 2[r8]
  FFF749B0  E10F04            mov.l   20h+var_10[sp], [r15]
  FFF749B3  710104            add     #20h+var_1C, sp, r1
  FFF749B6  6602              mov.l   #0, r2
  FFF749B8  05B62900          bsr.a   sub_FFF7736E  ; XREF OUT: 0xFFF7736E:sub_FFF7736E
  FFF749BC  710104            add     #20h+var_1C, sp, r1
  FFF749BF  39A7D6            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF749C2  4B79              add     r7, r9
  FFF749C4  4B7B              add     r7, r11
  FFF749C6  711600            add     #0, r1, r6
  FFF749C9  2905              blt.b   loc_FFF749CE  ; XREF OUT: 0xFFF749CE:loc_FFF749CE
  FFF749CB  381FFF            bra.w   loc_FFF748EA  ; XREF OUT: 0xFFF748EA:loc_FFF748EA
loc_FFF749CE:
  ; XREF IN: 0xFFF74909(Code_Near_Jump), 0xFFF74997(Code_Near_Jump), 0xFFF749C9(Code_Near_Jump)
  FFF749CE  AC8D              mov.l   20h+arg_8[sp], r5
  FFF749D0  EF61              mov.l   r6, r1
  FFF749D2  E359              mov.l   r9, [r5]
  FFF749D4  3F6D10            rtsd    #40h, r6-r13 ; '@'
loc_FFF749D7:
  ; XREF IN: 0xFFF748F0(Code_Near_Jump)
  FFF749D7  AC8D              mov.l   20h+arg_8[sp], r5
  FFF749D9  EF91              mov.l   r9, r1
  FFF749DB  E359              mov.l   r9, [r5]
  FFF749DD  3F6D10            rtsd    #40h, r6-r13
