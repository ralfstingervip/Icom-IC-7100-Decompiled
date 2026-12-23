; ============================================================================
; Function: sub_FFF266AD
; Address:  0xFFF266AD - 0xFFF2677D (size=208 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF289B5 (sub_FFF288CC) [Code_Near_Call]
;   <- 0xFFF28A5B (sub_FFF288CC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1D739 (sub_FFF1D739) [Code_Near_Call]
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A920 (sub_FFF1A920) [Code_Near_Call]
; ============================================================================

sub_FFF266AD:
  ; XREF IN: 0xFFF289B5(Code_Near_Call), 0xFFF28A5B(Code_Near_Call)
  FFF266AD  6E6A              pushm   r6-r10
  FFF266AF  058A70FF          bsr.a   sub_FFF1D739  ; XREF OUT: 0xFFF1D739:sub_FFF1D739
  FFF266B3  FB62C4B8F9FF      mov.l   #unk_FFF9B8C4, r6  ; XREF OUT: 0xFFF9B8C4:unk_FFF9B8C4
  FFF266B9  6351              mul     #5, r1
  FFF266BB  4B16              add     r1, r6
  FFF266BD  6608              mov.l   #0, r8
  FFF266BF  FBA2EAD50000      mov.l   #byte_D5EA, r10  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF266C5  6659              mov.l   #5, r9
loc_FFF266C7:
  ; XREF IN: 0xFFF26777(Code_Near_Jump)
  FFF266C7  EF85              mov.l   r8, r5
  FFF266C9  FB726EB20000      mov.l   #byte_B26E, r7  ; XREF OUT: 0x0000B26E:byte_B26E
  FFF266CF  6355              mul     #5, r5
  FFF266D1  4B57              add     r5, r7
  FFF266D3  EF71              mov.l   r7, r1
  FFF266D5  6653              mov.l   #5, r3
  FFF266D7  754220            mov.l   #20h, r2 ; ' '
  FFF266DA  7F88              sstr.b
  FFF266DC  5863              movu.b  [r6], r3
  FFF266DE  6103              cmp     #0, r3
  FFF266E0  3A9100            beq.w   loc_FFF26771  ; XREF OUT: 0xFFF26771:loc_FFF26771
  FFF266E3  75532D            cmp     #2Dh, r3 ; '-'
  FFF266E6  10                beq.s   loc_FFF266EE  ; XREF OUT: 0xFFF266EE:loc_FFF266EE
  FFF266E7  75532E            cmp     #2Eh, r3 ; '.'
  FFF266EA  202A              beq.b   loc_FFF26714  ; XREF OUT: 0xFFF26714:loc_FFF26714
  FFF266EC  2E67              bra.b   loc_FFF26753  ; XREF OUT: 0xFFF26753:loc_FFF26753
loc_FFF266EE:
  ; XREF IN: 0xFFF266E6(Code_Near_Jump)
  FFF266EE  FBF262340000      mov.l   #byte_3462, r15  ; XREF OUT: 0x00003462:byte_3462
  FFF266F4  58F5              movu.b  [r15], r5
  FFF266F6  6115              cmp     #1, r5
  FFF266F8  2179              bne.b   loc_FFF26771  ; XREF OUT: 0xFFF26771:loc_FFF26771
  FFF266FA  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF26700  F456              btst    #6, [r5].b
  FFF26702  200C              beq.b   loc_FFF2670E  ; XREF OUT: 0xFFF2670E:loc_FFF2670E
  FFF26704  FB521BA80000      mov.l   #byte_A81B, r5  ; XREF OUT: 0x0000A81B:byte_A81B
  FFF2670A  F457              btst    #7, [r5].b
  FFF2670C  2165              bne.b   loc_FFF26771  ; XREF OUT: 0xFFF26771:loc_FFF26771
loc_FFF2670E:
  ; XREF IN: 0xFFF26702(Code_Near_Jump)
  FFF2670E  F8795742          mov.w   #4257h, [r7]
  FFF26712  2E5F              bra.b   loc_FFF26771  ; XREF OUT: 0xFFF26771:loc_FFF26771
loc_FFF26714:
  ; XREF IN: 0xFFF266EA(Code_Near_Jump)
  FFF26714  59A108            movu.b  8[r10], r1
  FFF26717  F5A709            btst    #7, 9[r10].b
  FFF2671A  FCDB22            scgeu.l r2
  FFF2671D  64F1              and     #0Fh, r1
  FFF2671F  05687DFE          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF26723  59A308            movu.b  8[r10], r3
  FFF26726  FBE2E9D50000      mov.l   #byte_D5E9, r14  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF2672C  EF12              mov.l   r1, r2
  FFF2672E  6843              shlr    #4, r3
  FFF26730  58E1              movu.b  [r14], r1
  FFF26732  5B33              movu.b  r3, r3
  FFF26734  05EC41FF          bsr.a   sub_FFF1A920  ; XREF OUT: 0xFFF1A920:sub_FFF1A920
  FFF26738  6101              cmp     #0, r1
  FFF2673A  210D              bne.b   loc_FFF26747  ; XREF OUT: 0xFFF26747:loc_FFF26747
  FFF2673C  F87252414853      mov.l   #53484152h, [r7]
  FFF26742  3C7450            mov.b   #50h, 4[r7] ; 'P'
  FFF26745  2E2C              bra.b   loc_FFF26771  ; XREF OUT: 0xFFF26771:loc_FFF26771
loc_FFF26747:
  ; XREF IN: 0xFFF2673A(Code_Near_Jump)
  FFF26747  6111              cmp     #1, r1
  FFF26749  2128              bne.b   loc_FFF26771  ; XREF OUT: 0xFFF26771:loc_FFF26771
  FFF2674B  F87254464F53      mov.l   #534F4654h, [r7]
  FFF26751  2E20              bra.b   loc_FFF26771  ; XREF OUT: 0xFFF26771:loc_FFF26771
loc_FFF26753:
  ; XREF IN: 0xFFF266EC(Code_Near_Jump)
  FFF26753  EF35              mov.l   r3, r5
  FFF26755  FB4202B7F9FF      mov.l   #unk_FFF9B702, r4  ; XREF OUT: 0xFFF9B702:unk_FFF9B702
  FFF2675B  6355              mul     #5, r5
  FFF2675D  4B54              add     r5, r4
  FFF2675F  6651              mov.l   #5, r1
  FFF26761  EF72              mov.l   r7, r2
loc_FFF26763:
  ; XREF IN: 0xFFF2676F(Code_Near_Jump)
  FFF26763  5845              movu.b  [r4], r5
  FFF26765  6105              cmp     #0, r5
  FFF26767  12                beq.s   loc_FFF26771  ; XREF OUT: 0xFFF26771:loc_FFF26771
  FFF26768  FD2025            mov.b   r5, [r2+]
  FFF2676B  6214              add     #1, r4
  FFF2676D  6011              sub     #1, r1
  FFF2676F  21F4              bne.b   loc_FFF26763  ; XREF OUT: 0xFFF26763:loc_FFF26763
loc_FFF26771:
  ; XREF IN: 0xFFF266E0(Code_Near_Jump), 0xFFF266F8(Code_Near_Jump), 0xFFF2670C(Code_Near_Jump), 0xFFF26712(Code_Near_Jump), 0xFFF26745(Code_Near_Jump), 0xFFF26749(Code_Near_Jump), 0xFFF26751(Code_Near_Jump), 0xFFF26767(Code_Near_Jump)
  FFF26771  6216              add     #1, r6
  FFF26773  6218              add     #1, r8
  FFF26775  6019              sub     #1, r9
  FFF26777  3B50FF            bne.w   loc_FFF266C7  ; XREF OUT: 0xFFF266C7:loc_FFF266C7
  FFF2677A  3F6A05            rtsd    #14h, r6-r10
