; ============================================================================
; Function: sub_FFF5E95A
; Address:  0xFFF5E95A - 0xFFF5E9FB (size=161 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F75A (sub_FFF5F6C0) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF5D742 (sub_FFF5D742) [Code_Near_Call]
;   -> 0xFFF613B5 (sub_FFF613B5) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF6133D (sub_FFF6133D) [Code_Near_Call]
;   -> 0xFFF650D7 (sub_FFF650D7) [Code_Near_Call]
;   -> 0xFFF5E772 (sub_FFF5E772) [Code_Near_Call]
; ============================================================================

sub_FFF5E95A:
  ; XREF IN: 0xFFF5F75A(Code_Near_Call)
  FFF5E95A  7EA6              push.l  r6
  FFF5E95C  710094            add     #-6Ch, sp, sp
  FFF5E95F  EF01              mov.l   sp, r1
  FFF5E961  3999E4            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5E964  FB4210150000      mov.l   #byte_1510, r4  ; XREF OUT: 0x00001510:byte_1510
  FFF5E96A  E44003            mov.l   [r4], 6Ch+var_60[sp]
  FFF5E96D  FB623B160100      mov.l   #byte_1163B, r6  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5E973  710238            add     #6Ch+var_34, sp, r2
  FFF5E976  EF61              mov.l   r6, r1
  FFF5E978  39CAED            bsr.w   sub_FFF5D742  ; XREF OUT: 0xFFF5D742:sub_FFF5D742
  FFF5E97B  6101              cmp     #0, r1
  FFF5E97D  217B              bne.b   loc_FFF5E9F8  ; XREF OUT: 0xFFF5E9F8:loc_FFF5E9F8
  FFF5E97F  AD8D              mov.l   6Ch+var_10[sp], r5
  FFF5E981  7C05              btst    #0, r5
  FFF5E983  2018              beq.b   loc_FFF5E99B  ; XREF OUT: 0xFFF5E99B:loc_FFF5E99B
  FFF5E985  7A05              bclr    #0, r5
  FFF5E987  A58D              mov.l   r5, 6Ch+var_10[sp]
  FFF5E989  710238            add     #6Ch+var_34, sp, r2
  FFF5E98C  EF61              mov.l   r6, r1
  FFF5E98E  39272A            bsr.w   sub_FFF613B5  ; XREF OUT: 0xFFF613B5:sub_FFF613B5
  FFF5E991  754244            mov.l   #44h, r2 ; 'D'
  FFF5E994  39CAE5            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5E997  6101              cmp     #0, r1
  FFF5E999  215F              bne.b   loc_FFF5E9F8  ; XREF OUT: 0xFFF5E9F8:loc_FFF5E9F8
loc_FFF5E99B:
  ; XREF IN: 0xFFF5E983(Code_Near_Jump)
  FFF5E99B  EF02              mov.l   sp, r2
  FFF5E99D  EF61              mov.l   r6, r1
  FFF5E99F  399E29            bsr.w   sub_FFF6133D  ; XREF OUT: 0xFFF6133D:sub_FFF6133D
  FFF5E9A2  754244            mov.l   #44h, r2 ; 'D'
  FFF5E9A5  39B9E5            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5E9A8  6101              cmp     #0, r1
  FFF5E9AA  214E              bne.b   loc_FFF5E9F8  ; XREF OUT: 0xFFF5E9F8:loc_FFF5E9F8
  FFF5E9AC  EF61              mov.l   r6, r1
  FFF5E9AE  6602              mov.l   #0, r2
  FFF5E9B0  05276700          bsr.a   sub_FFF650D7  ; XREF OUT: 0xFFF650D7:sub_FFF650D7
  FFF5E9B4  6111              cmp     #1, r1
  FFF5E9B6  2112              bne.b   loc_FFF5E9C8  ; XREF OUT: 0xFFF5E9C8:loc_FFF5E9C8
  FFF5E9B8  FB421C77F8FF      mov.l   #unk_FFF8771C, r4  ; XREF OUT: 0xFFF8771C:unk_FFF8771C
  FFF5E9BE  A9C5              mov.l   18h[r4], r5
  FFF5E9C0  F85600            mov.l   #0, [r5]
  FFF5E9C3  A8CD              mov.l   0Ch[r4], r5
  FFF5E9C5  F85400            mov.b   #0, [r5]
loc_FFF5E9C8:
  ; XREF IN: 0xFFF5E9B6(Code_Near_Jump)
  FFF5E9C8  FB421C77F8FF      mov.l   #unk_FFF8771C, r4  ; XREF OUT: 0xFFF8771C:unk_FFF8771C
  FFF5E9CE  AB45              mov.l   30h[r4], r5
  FFF5E9D0  F85401            mov.b   #1, [r5]
  FFF5E9D3  399FFD            bsr.w   sub_FFF5E772  ; XREF OUT: 0xFFF5E772:sub_FFF5E772
  FFF5E9D6  6614              mov.l   #1, r4
  FFF5E9D8  FB321D160100      mov.l   #byte_1161D, r3  ; XREF OUT: 0x0001161D:byte_1161D
  FFF5E9DE  C334              mov.b   r4, [r3]
  FFF5E9E0  FB321E160100      mov.l   #byte_1161E, r3  ; XREF OUT: 0x0001161E:byte_1161E
  FFF5E9E6  C334              mov.b   r4, [r3]
  FFF5E9E8  FB321F160100      mov.l   #byte_1161F, r3  ; XREF OUT: 0x0001161F:byte_1161F
  FFF5E9EE  C334              mov.b   r4, [r3]
  FFF5E9F0  FB3220160100      mov.l   #byte_11620, r3  ; XREF OUT: 0x00011620:byte_11620
  FFF5E9F6  C334              mov.b   r4, [r3]
loc_FFF5E9F8:
  ; XREF IN: 0xFFF5E97D(Code_Near_Jump), 0xFFF5E999(Code_Near_Jump), 0xFFF5E9AA(Code_Near_Jump)
  FFF5E9F8  3F661C            rtsd    #70h, r6-r6
