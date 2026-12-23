; ============================================================================
; Function: sub_FFF63319
; Address:  0xFFF63319 - 0xFFF633C6 (size=173 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF638CC (sub_FFF6386A) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF6BF73 (sub_FFF6BF73) [Code_Near_Call]
;   -> 0xFFF5DCD5 (sub_FFF5DCD5) [Code_Near_Call]
;   -> 0xFFF6142D (sub_FFF6142D) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
;   -> 0xFFF5E9FB (sub_FFF5E9FB) [Code_Near_Call]
;   -> 0xFFF5DCFF (sub_FFF5DCFF) [Code_Near_Call]
;   -> 0xFFF5EB11 (sub_FFF5EB11) [Code_Near_Call]
; ============================================================================

sub_FFF63319:
  ; XREF IN: 0xFFF638CC(Code_Near_Call)
  FFF63319  6E69              pushm   r6-r9
  FFF6331B  EF16              mov.l   r1, r6
  FFF6331D  EF38              mov.l   r3, r8
  FFF6331F  EF29              mov.l   r2, r9
  FFF63321  05528C00          bsr.a   sub_FFF6BF73  ; XREF OUT: 0xFFF6BF73:sub_FFF6BF73
  FFF63325  5B65              movu.b  r6, r5
  FFF63327  FB721C78F8FF      mov.l   #unk_FFF8781C, r7  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF6332D  751544            mul     #44h, r5 ; 'D'
  FFF63330  4B57              add     r5, r7
  FFF63332  5872              movu.b  [r7], r2
  FFF63334  05A1A9FF          bsr.a   sub_FFF5DCD5  ; XREF OUT: 0xFFF5DCD5:sub_FFF5DCD5
  FFF63338  6605              mov.l   #0, r5
  FFF6333A  7EA5              push.l  r5
  FFF6333C  F57A0A            push.l  28h[r7]
  FFF6333F  F57A08            push.l  20h[r7]
  FFF63342  6040              sub     #4, sp
  FFF63344  A97A              mov.l   14h[r7], r2
  FFF63346  EC81              mov.l   [r8], r1
  FFF63348  F8090101          mov.w   #101h, 10h+var_10[sp]
  FFF6334C  FB424C190000      mov.l   #byte_194C, r4  ; XREF OUT: 0x0000194C:byte_194C
  FFF63352  FB3248190000      mov.l   #byte_1948, r3  ; XREF OUT: 0x00001948:byte_1948
  FFF63358  05D5E0FF          bsr.a   sub_FFF6142D  ; XREF OUT: 0xFFF6142D:sub_FFF6142D
  FFF6335C  710010            add     #10h, sp, sp
  FFF6335F  E391              mov.l   r1, [r9]
  FFF63361  754244            mov.l   #44h, r2 ; 'D'
  FFF63364  39B3F4            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF63367  EF16              mov.l   r1, r6
  FFF63369  EC81              mov.l   [r8], r1
  FFF6336B  059AE0FF          bsr.a   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF6336F  E391              mov.l   r1, [r9]
  FFF63371  754244            mov.l   #44h, r2 ; 'D'
  FFF63374  39A3F4            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF63377  FB42A8160100      mov.l   #byte_116A8, r4  ; XREF OUT: 0x000116A8:byte_116A8
  FFF6337D  5845              movu.b  [r4], r5
  FFF6337F  6115              cmp     #1, r5
  FFF63381  2040              beq.b   loc_FFF633C1  ; XREF OUT: 0xFFF633C1:loc_FFF633C1
  FFF63383  6106              cmp     #0, r6
  FFF63385  200D              beq.b   loc_FFF63392  ; XREF OUT: 0xFFF63392:loc_FFF63392
  FFF63387  FB42271A0100      mov.l   #byte_11A27, r4  ; XREF OUT: 0x00011A27:byte_11A27
  FFF6338D  F84401            mov.b   #1, [r4]
  FFF63390  2E31              bra.b   loc_FFF633C1  ; XREF OUT: 0xFFF633C1:loc_FFF633C1
loc_FFF63392:
  ; XREF IN: 0xFFF63385(Code_Near_Jump)
  FFF63392  A97D              mov.l   14h[r7], r5
  FFF63394  AB79              mov.l   34h[r7], r1
  FFF63396  EC52              mov.l   [r5], r2
  FFF63398  0563B6FF          bsr.a   sub_FFF5E9FB  ; XREF OUT: 0xFFF5E9FB:sub_FFF5E9FB
  FFF6339C  FB5248190000      mov.l   #byte_1948, r5  ; XREF OUT: 0x00001948:byte_1948
  FFF633A2  EC52              mov.l   [r5], r2
  FFF633A4  FB524C190000      mov.l   #byte_194C, r5  ; XREF OUT: 0x0000194C:byte_194C
  FFF633AA  5873              movu.b  [r7], r3
  FFF633AC  EC51              mov.l   [r5], r1
  FFF633AE  0551A9FF          bsr.a   sub_FFF5DCFF  ; XREF OUT: 0xFFF5DCFF:sub_FFF5DCFF
  FFF633B2  A97D              mov.l   14h[r7], r5
  FFF633B4  5872              movu.b  [r7], r2
  FFF633B6  EC51              mov.l   [r5], r1
  FFF633B8  0559B7FF          bsr.a   sub_FFF5EB11  ; XREF OUT: 0xFFF5EB11:sub_FFF5EB11
  FFF633BC  AAFD              mov.l   2Ch[r7], r5
  FFF633BE  F85400            mov.b   #0, [r5]
loc_FFF633C1:
  ; XREF IN: 0xFFF63381(Code_Near_Jump), 0xFFF63390(Code_Near_Jump)
  FFF633C1  EF61              mov.l   r6, r1
  FFF633C3  3F6904            rtsd    #10h, r6-r9
