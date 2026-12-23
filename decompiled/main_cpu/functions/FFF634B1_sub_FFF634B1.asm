; ============================================================================
; Function: sub_FFF634B1
; Address:  0xFFF634B1 - 0xFFF63559 (size=168 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6393D (sub_FFF6386A) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF6BF7A (sub_FFF6BF7A) [Code_Near_Call]
;   -> 0xFFF5DCAB (sub_FFF5DCAB) [Code_Near_Call]
;   -> 0xFFF6142D (sub_FFF6142D) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
;   -> 0xFFF5DCFF (sub_FFF5DCFF) [Code_Near_Call]
;   -> 0xFFF5E9FB (sub_FFF5E9FB) [Code_Near_Call]
; ============================================================================

sub_FFF634B1:
  ; XREF IN: 0xFFF6393D(Code_Near_Call)
  FFF634B1  6E6A              pushm   r6-r10
  FFF634B3  EF16              mov.l   r1, r6
  FFF634B5  EF47              mov.l   r4, r7
  FFF634B7  EF39              mov.l   r3, r9
  FFF634B9  EF2A              mov.l   r2, r10
  FFF634BB  05BF8A00          bsr.a   sub_FFF6BF7A  ; XREF OUT: 0xFFF6BF7A:sub_FFF6BF7A
  FFF634BF  5B65              movu.b  r6, r5
  FFF634C1  FB821C78F8FF      mov.l   #unk_FFF8781C, r8  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF634C7  751544            mul     #44h, r5 ; 'D'
  FFF634CA  4B58              add     r5, r8
  FFF634CC  5882              movu.b  [r8], r2
  FFF634CE  05DDA7FF          bsr.a   sub_FFF5DCAB  ; XREF OUT: 0xFFF5DCAB:sub_FFF5DCAB
  FFF634D2  F47A              push.l  [r7]
  FFF634D4  F58A09            push.l  24h[r8]
  FFF634D7  F58A07            push.l  1Ch[r8]
  FFF634DA  6040              sub     #4, sp
  FFF634DC  ED8304            mov.l   10h[r8], r3
  FFF634DF  EC91              mov.l   [r9], r1
  FFF634E1  F8090201          mov.w   #102h, 10h+var_10[sp]
  FFF634E5  FB424C190000      mov.l   #byte_194C, r4  ; XREF OUT: 0x0000194C:byte_194C
  FFF634EB  FB2244190000      mov.l   #byte_1944, r2  ; XREF OUT: 0x00001944:byte_1944
  FFF634F1  053CDFFF          bsr.a   sub_FFF6142D  ; XREF OUT: 0xFFF6142D:sub_FFF6142D
  FFF634F5  710010            add     #10h, sp, sp
  FFF634F8  E3A1              mov.l   r1, [r10]
  FFF634FA  754244            mov.l   #44h, r2 ; 'D'
  FFF634FD  391AF3            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF63500  EF16              mov.l   r1, r6
  FFF63502  EC91              mov.l   [r9], r1
  FFF63504  0501DFFF          bsr.a   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF63508  E3A1              mov.l   r1, [r10]
  FFF6350A  754244            mov.l   #44h, r2 ; 'D'
  FFF6350D  390AF3            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF63510  FB42A8160100      mov.l   #byte_116A8, r4  ; XREF OUT: 0x000116A8:byte_116A8
  FFF63516  5845              movu.b  [r4], r5
  FFF63518  6115              cmp     #1, r5
  FFF6351A  203A              beq.b   loc_FFF63554  ; XREF OUT: 0xFFF63554:loc_FFF63554
  FFF6351C  6106              cmp     #0, r6
  FFF6351E  200D              beq.b   loc_FFF6352B  ; XREF OUT: 0xFFF6352B:loc_FFF6352B
  FFF63520  FB42271A0100      mov.l   #byte_11A27, r4  ; XREF OUT: 0x00011A27:byte_11A27
  FFF63526  F84401            mov.b   #1, [r4]
  FFF63529  2E2B              bra.b   loc_FFF63554  ; XREF OUT: 0xFFF63554:loc_FFF63554
loc_FFF6352B:
  ; XREF IN: 0xFFF6351E(Code_Near_Jump)
  FFF6352B  ED8504            mov.l   10h[r8], r5
  FFF6352E  5883              movu.b  [r8], r3
  FFF63530  EC52              mov.l   [r5], r2
  FFF63532  FB524C190000      mov.l   #byte_194C, r5  ; XREF OUT: 0x0000194C:byte_194C
  FFF63538  EC51              mov.l   [r5], r1
  FFF6353A  05C5A7FF          bsr.a   sub_FFF5DCFF  ; XREF OUT: 0xFFF5DCFF:sub_FFF5DCFF
  FFF6353E  ED8504            mov.l   10h[r8], r5
  FFF63541  ED810E            mov.l   38h[r8], r1
  FFF63544  EC52              mov.l   [r5], r2
  FFF63546  05B5B4FF          bsr.a   sub_FFF5E9FB  ; XREF OUT: 0xFFF5E9FB:sub_FFF5E9FB
  FFF6354A  ED810C            mov.l   30h[r8], r1
  FFF6354D  A982              mov.l   arg_0[sp], r2
  FFF6354F  FB36FF            mov.l   #-1, r3
  FFF63552  7F87              smovu
loc_FFF63554:
  ; XREF IN: 0xFFF6351A(Code_Near_Jump), 0xFFF63529(Code_Near_Jump)
  FFF63554  EF61              mov.l   r6, r1
  FFF63556  3F6A05            rtsd    #14h, r6-r10
