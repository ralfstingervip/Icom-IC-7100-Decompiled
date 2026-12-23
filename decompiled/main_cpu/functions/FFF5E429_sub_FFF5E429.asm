; ============================================================================
; Function: sub_FFF5E429
; Address:  0xFFF5E429 - 0xFFF5E4A0 (size=119 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5E51A (sub_FFF5E4A0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
; ============================================================================

sub_FFF5E429:
  ; XREF IN: 0xFFF5E51A(Code_Near_Call)
  FFF5E429  6E67              pushm   r6-r7
  FFF5E42B  6040              sub     #4, sp
  FFF5E42D  EF16              mov.l   r1, r6
  FFF5E42F  F80600            mov.l   #0, 4+var_4[sp]
  FFF5E432  6222              add     #2, r2
  FFF5E434  EF01              mov.l   sp, r1
  FFF5E436  6663              mov.l   #6, r3
  FFF5E438  0582CAFB          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF5E43C  5B65              movu.b  r6, r5
  FFF5E43E  FB221C77F8FF      mov.l   #unk_FFF8771C, r2  ; XREF OUT: 0xFFF8771C:unk_FFF8771C
  FFF5E444  751548            mul     #48h, r5 ; 'H'
  FFF5E447  4B52              add     r5, r2
  FFF5E449  A82D              mov.l   4[r2], r5
  FFF5E44B  EC07              mov.l   4+var_4[sp], r7
  FFF5E44D  AA26              mov.l   20h[r2], r6
  FFF5E44F  4857              add     [r5], r7
  FFF5E451  E307              mov.l   r7, 4+var_4[sp]
  FFF5E453  5C65              movu.w  [r6], r5
  FFF5E455  ED2F0E            mov.l   38h[r2], r15
  FFF5E458  6C35              shll    #3, r5
  FFF5E45A  4BF5              add     r15, r5
  FFF5E45C  06855701          cmp     4[r5].l, r7
  FFF5E460  203D              beq.b   loc_FFF5E49D  ; XREF OUT: 0xFFF5E49D:loc_FFF5E49D
  FFF5E462  A92D              mov.l   14h[r2], r5
  FFF5E464  6603              mov.l   #0, r3
  FFF5E466  EC51              mov.l   [r5], r1
  FFF5E468  6101              cmp     #0, r1
  FFF5E46A  2033              beq.b   loc_FFF5E49D  ; XREF OUT: 0xFFF5E49D:loc_FFF5E49D
  FFF5E46C  6011              sub     #1, r1
loc_FFF5E46E:
  ; XREF IN: 0xFFF5E494(Code_Near_Jump), 0xFFF5E499(Code_Near_Jump)
  FFF5E46E  DF33              mov.w   r3, r3
  FFF5E470  DF11              mov.w   r1, r1
  FFF5E472  4713              cmp     r1, r3
  FFF5E474  2A27              bgt.b   loc_FFF5E49B  ; XREF OUT: 0xFFF5E49B:loc_FFF5E49B
  FFF5E476  FF2431            add     r3, r1, r4
  FFF5E479  FD748402          div     #2, r4
  FFF5E47D  DF44              mov.w   r4, r4
  FFF5E47F  FDC345            shll    #3, r4, r5
  FFF5E482  4BF5              add     r15, r5
  FFF5E484  A85D              mov.l   4[r5], r5
  FFF5E486  4775              cmp     r7, r5
  FFF5E488  1D                bne.s   loc_FFF5E48D  ; XREF OUT: 0xFFF5E48D:loc_FFF5E48D
  FFF5E489  EF43              mov.l   r4, r3
  FFF5E48B  2E10              bra.b   loc_FFF5E49B  ; XREF OUT: 0xFFF5E49B:loc_FFF5E49B
loc_FFF5E48D:
  ; XREF IN: 0xFFF5E488(Code_Near_Jump)
  FFF5E48D  4775              cmp     r7, r5
  FFF5E48F  2207              bgeu.b  loc_FFF5E496  ; XREF OUT: 0xFFF5E496:loc_FFF5E496
  FFF5E491  714301            add     #1, r4, r3
  FFF5E494  2EDA              bra.b   loc_FFF5E46E  ; XREF OUT: 0xFFF5E46E:loc_FFF5E46E
loc_FFF5E496:
  ; XREF IN: 0xFFF5E48F(Code_Near_Jump)
  FFF5E496  7141FF            add     #-1, r4, r1
  FFF5E499  2ED5              bra.b   loc_FFF5E46E  ; XREF OUT: 0xFFF5E46E:loc_FFF5E46E
loc_FFF5E49B:
  ; XREF IN: 0xFFF5E474(Code_Near_Jump), 0xFFF5E48B(Code_Near_Jump)
  FFF5E49B  D363              mov.w   r3, [r6]
loc_FFF5E49D:
  ; XREF IN: 0xFFF5E460(Code_Near_Jump), 0xFFF5E46A(Code_Near_Jump)
  FFF5E49D  3F6703            rtsd    #0Ch, r6-r7
