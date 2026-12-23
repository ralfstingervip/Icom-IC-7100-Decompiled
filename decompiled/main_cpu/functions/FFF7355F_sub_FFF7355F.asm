; ============================================================================
; Function: sub_FFF7355F
; Address:  0xFFF7355F - 0xFFF73641 (size=226 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF73716 (sub_FFF736DD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF72771 (sub_FFF72771) [Code_Near_Call]
;   -> 0xFFF7704D (sub_FFF7704D) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
; ============================================================================

sub_FFF7355F:
  ; XREF IN: 0xFFF73716(Code_Near_Call)
  FFF7355F  6E6D              pushm   r6-r13
  FFF73561  7100EC            add     #-14h, sp, sp
  FFF73564  ED1B0D            mov.l   34h[r1], r11
  FFF73567  EF28              mov.l   r2, r8
  FFF73569  EDB91E            mov.l   78h[r11], r9
  FFF7356C  F80600            mov.l   #0, 14h+var_14[sp]
  FFF7356F  A915              mov.l   10h[r1], r5
  FFF73571  EF1A              mov.l   r1, r10
  FFF73573  7DF5              btst    #1Fh, r5
  FFF73575  200D              beq.b   loc_FFF73582  ; XREF OUT: 0xFFF73582:loc_FFF73582
  FFF73577  ED0E0E            mov.l   14h+arg_0[sp], r14
  FFF7357A  6601              mov.l   #0, r1
  FFF7357C  F8E6FF            mov.l   #-1, [r14]
  FFF7357F  3F6D0D            rtsd    #34h, r6-r13 ; '4'
loc_FFF73582:
  ; XREF IN: 0xFFF73575(Code_Near_Jump)
  FFF73582  6424              and     #2, r4
  FFF73584  EF4D              mov.l   r4, r13
  FFF73586  EDA405            mov.l   14h[r10], r4
  FFF73589  ED911E            mov.l   78h[r9], r1
  FFF7358C  610D              cmp     #0, r13
  FFF7358E  18                bne.s   loc_FFF73596  ; XREF OUT: 0xFFF73596:loc_FFF73596
  FFF7358F  FD6114            shar    r1, r4
  FFF73592  EF45              mov.l   r4, r5
  FFF73594  2E1B              bra.b   loc_FFF735AF  ; XREF OUT: 0xFFF735AF:loc_FFF735AF
loc_FFF73596:
  ; XREF IN: 0xFFF7358E(Code_Near_Jump)
  FFF73596  ED9521            mov.l   84h[r9], r5
  FFF73599  FF2254            add     r5, r4, r2
  FFF7359C  ED941D            mov.l   74h[r9], r4
  FFF7359F  6012              sub     #1, r2
  FFF735A1  FD6042            shlr    r4, r2
  FFF735A4  1B                bne.s   loc_FFF735A7  ; XREF OUT: 0xFFF735A7:loc_FFF735A7
  FFF735A5  6212              add     #1, r2
loc_FFF735A7:
  ; XREF IN: 0xFFF735A4(Code_Near_Jump)
  FFF735A7  ED9420            mov.l   80h[r9], r4
  FFF735AA  FD6242            shll    r4, r2
  FFF735AD  EF25              mov.l   r2, r5
loc_FFF735AF:
  ; XREF IN: 0xFFF73594(Code_Near_Jump)
  FFF735AF  FD6113            shar    r1, r3
  FFF735B2  FF2783            add     r8, r3, r7
  FFF735B5  4757              cmp     r5, r7
  FFF735B7  2504              bleu.b  loc_FFF735BB  ; XREF OUT: 0xFFF735BB:loc_FFF735BB
  FFF735B9  EF57              mov.l   r5, r7
loc_FFF735BB:
  ; XREF IN: 0xFFF735B7(Code_Near_Jump)
  FFF735BB  6606              mov.l   #0, r6
  FFF735BD  EF0C              mov.l   sp, r12
  FFF735BF  2E79              bra.b   loc_FFF73638  ; XREF OUT: 0xFFF73638:loc_FFF73638
loc_FFF735C1:
  ; XREF IN: 0xFFF7363A(Code_Near_Jump)
  FFF735C1  6106              cmp     #0, r6
  FFF735C3  2018              beq.b   loc_FFF735DB  ; XREF OUT: 0xFFF735DB:loc_FFF735DB
  FFF735C5  ED9420            mov.l   80h[r9], r4
  FFF735C8  6613              mov.l   #1, r3
  FFF735CA  FD6243            shll    r4, r3
  FFF735CD  6013              sub     #1, r3
  FFF735CF  FC3338            tst     r3, r8
  FFF735D2  11                beq.s   loc_FFF735DB  ; XREF OUT: 0xFFF735DB:loc_FFF735DB
  FFF735D3  EC05              mov.l   14h+var_14[sp], r5
  FFF735D5  6215              add     #1, r5
  FFF735D7  E305              mov.l   r5, 14h+var_14[sp]
  FFF735D9  2E2B              bra.b   loc_FFF73604  ; XREF OUT: 0xFFF73604:loc_FFF73604
loc_FFF735DB:
  ; XREF IN: 0xFFF735C3(Code_Near_Jump), 0xFFF735D2(Code_Near_Jump)
  FFF735DB  EFA1              mov.l   r10, r1
  FFF735DD  EF82              mov.l   r8, r2
  FFF735DF  EFC3              mov.l   r12, r3
  FFF735E1  3990F1            bsr.w   sub_FFF72771  ; XREF OUT: 0xFFF72771:sub_FFF72771
  FFF735E4  6101              cmp     #0, r1
  FFF735E6  2808              bge.b   loc_FFF735EE  ; XREF OUT: 0xFFF735EE:loc_FFF735EE
  FFF735E8  6106              cmp     #0, r6
  FFF735EA  2A52              bgt.b   loc_FFF7363C  ; XREF OUT: 0xFFF7363C:loc_FFF7363C
  FFF735EC  2E52              bra.b   loc_FFF7363E  ; XREF OUT: 0xFFF7363E:loc_FFF7363E
loc_FFF735EE:
  ; XREF IN: 0xFFF735E6(Code_Near_Jump)
  FFF735EE  6106              cmp     #0, r6
  FFF735F0  18                bne.s   loc_FFF735F8  ; XREF OUT: 0xFFF735F8:loc_FFF735F8
  FFF735F1  ED0E0E            mov.l   14h+arg_0[sp], r14
  FFF735F4  E00E              mov.l   14h+var_14[sp], [r14]
  FFF735F6  2E0E              bra.b   loc_FFF73604  ; XREF OUT: 0xFFF73604:loc_FFF73604
loc_FFF735F8:
  ; XREF IN: 0xFFF735F0(Code_Near_Jump)
  FFF735F8  ED0E0E            mov.l   14h+arg_0[sp], r14
  FFF735FB  ECE5              mov.l   [r14], r5
  FFF735FD  4B65              add     r6, r5
  FFF735FF  068405            cmp     [sp].l, r5
  FFF73602  213A              bne.b   loc_FFF7363C  ; XREF OUT: 0xFFF7363C:loc_FFF7363C
loc_FFF73604:
  ; XREF IN: 0xFFF735D9(Code_Near_Jump), 0xFFF735F6(Code_Near_Jump)
  FFF73604  710F04            add     #14h+var_10, sp, r15
  FFF73607  7EAF              push.l  r15
  FFF73609  ED9422            mov.l   88h[r9], r4
  FFF7360C  A80A              mov.l   18h+var_14[sp], r2
  FFF7360E  6623              mov.l   #2, r3
  FFF73610  EFB1              mov.l   r11, r1
  FFF73612  053B3A00          bsr.a   sub_FFF7704D  ; XREF OUT: 0xFFF7704D:sub_FFF7704D
  FFF73616  6240              add     #4, sp
  FFF73618  6101              cmp     #0, r1
  FFF7361A  211A              bne.b   loc_FFF73634  ; XREF OUT: 0xFFF73634:loc_FFF73634
  FFF7361C  610D              cmp     #0, r13
  FFF7361E  1A                bne.s   loc_FFF73628  ; XREF OUT: 0xFFF73628:loc_FFF73628
  FFF7361F  710104            add     #14h+var_10, sp, r1
  FFF73622  05CB3C00          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
  FFF73626  2E16              bra.b   loc_FFF7363C  ; XREF OUT: 0xFFF7363C:loc_FFF7363C
loc_FFF73628:
  ; XREF IN: 0xFFF7361E(Code_Near_Jump)
  FFF73628  A80D              mov.l   14h+var_10[sp], r5
  FFF7362A  710104            add     #14h+var_10, sp, r1
  FFF7362D  F856FF            mov.l   #-1, [r5]
  FFF73630  05BD3C00          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF73634:
  ; XREF IN: 0xFFF7361A(Code_Near_Jump)
  FFF73634  6218              add     #1, r8
  FFF73636  6216              add     #1, r6
loc_FFF73638:
  ; XREF IN: 0xFFF735BF(Code_Near_Jump)
  FFF73638  4778              cmp     r7, r8
  FFF7363A  2387              bltu.b  loc_FFF735C1  ; XREF OUT: 0xFFF735C1:loc_FFF735C1
loc_FFF7363C:
  ; XREF IN: 0xFFF735EA(Code_Near_Jump), 0xFFF73602(Code_Near_Jump), 0xFFF73626(Code_Near_Jump)
  FFF7363C  EF61              mov.l   r6, r1
loc_FFF7363E:
  ; XREF IN: 0xFFF735EC(Code_Near_Jump)
  FFF7363E  3F6D0D            rtsd    #34h, r6-r13
