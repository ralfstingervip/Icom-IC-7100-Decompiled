; ============================================================================
; Function: sub_FFF5E4A0
; Address:  0xFFF5E4A0 - 0xFFF5E522 (size=130 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63EC2 (sub_FFF63E27) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5E522 (sub_FFF5E522) [Code_Near_Call]
;   -> 0xFFF5E2CC (sub_FFF5E2CC) [Code_Near_Call]
;   -> 0xFFF5E429 (sub_FFF5E429) [Code_Near_Call]
; ============================================================================

sub_FFF5E4A0:
  ; XREF IN: 0xFFF63EC2(Code_Near_Call)
  FFF5E4A0  6E69              pushm   r6-r9
  FFF5E4A2  710090            add     #-70h, sp, sp
  FFF5E4A5  EF48              mov.l   r4, r8
  FFF5E4A7  EF27              mov.l   r2, r7
  FFF5E4A9  EF19              mov.l   r1, r9
  FFF5E4AB  EF36              mov.l   r3, r6
  FFF5E4AD  6102              cmp     #0, r2
  FFF5E4AF  12                beq.s   loc_FFF5E4B9  ; XREF OUT: 0xFFF5E4B9:loc_FFF5E4B9
  FFF5E4B0  EF01              mov.l   sp, r1
  FFF5E4B2  EF72              mov.l   r7, r2
  FFF5E4B4  FB36FF            mov.l   #-1, r3
  FFF5E4B7  7F87              smovu
loc_FFF5E4B9:
  ; XREF IN: 0xFFF5E4AF(Code_Near_Jump)
  FFF5E4B9  FB5207CEF9FF      mov.l   #(aNenwsesw+8), r5; ""  ; XREF OUT: 0xFFF9CE07
  FFF5E4BF  5B66              movu.b  r6, r6
  FFF5E4C1  FEC652            movu.b  [r6, r5], r2
  FFF5E4C4  71016C            add     #70h+var_4, sp, r1
  FFF5E4C7  6603              mov.l   #0, r3
  FFF5E4C9  395900            bsr.w   sub_FFF5E522  ; XREF OUT: 0xFFF5E522:sub_FFF5E522
  FFF5E4CC  711600            add     #0, r1, r6
  FFF5E4CF  214E              bne.b   loc_FFF5E51D  ; XREF OUT: 0xFFF5E51D:loc_FFF5E51D
  FFF5E4D1  6107              cmp     #0, r7
  FFF5E4D3  2032              beq.b   loc_FFF5E505  ; XREF OUT: 0xFFF5E505:loc_FFF5E505
  FFF5E4D5  FB321C77F8FF      mov.l   #unk_FFF8771C, r3  ; XREF OUT: 0xFFF8771C:unk_FFF8771C
  FFF5E4DB  A8BC              mov.l   0Ch[r3], r4
  FFF5E4DD  5845              movu.b  [r4], r5
  FFF5E4DF  6105              cmp     #0, r5
  FFF5E4E1  200C              beq.b   loc_FFF5E4ED  ; XREF OUT: 0xFFF5E4ED:loc_FFF5E4ED
  FFF5E4E3  A935              mov.l   10h[r3], r5
  FFF5E4E5  EC54              mov.l   [r5], r4
  FFF5E4E7  06853410          cmp     40h[r3].l, r4
  FFF5E4EB  211A              bne.b   loc_FFF5E505  ; XREF OUT: 0xFFF5E505:loc_FFF5E505
loc_FFF5E4ED:
  ; XREF IN: 0xFFF5E4E1(Code_Near_Jump)
  FFF5E4ED  7EA8              push.l  r8
  FFF5E4EF  7EA7              push.l  r7
  FFF5E4F1  710308            add     #78h+var_70, sp, r3
  FFF5E4F4  71021C            add     #78h+var_5C, sp, r2
  FFF5E4F7  6601              mov.l   #0, r1
  FFF5E4F9  EF94              mov.l   r9, r4
  FFF5E4FB  39D1FD            bsr.w   sub_FFF5E2CC  ; XREF OUT: 0xFFF5E2CC:sub_FFF5E2CC
  FFF5E4FE  6280              add     #8, sp
  FFF5E500  711600            add     #0, r1, r6
  FFF5E503  211A              bne.b   loc_FFF5E51D  ; XREF OUT: 0xFFF5E51D:loc_FFF5E51D
loc_FFF5E505:
  ; XREF IN: 0xFFF5E4D3(Code_Near_Jump), 0xFFF5E4EB(Code_Near_Jump)
  FFF5E505  6107              cmp     #0, r7
  FFF5E507  2016              beq.b   loc_FFF5E51D  ; XREF OUT: 0xFFF5E51D:loc_FFF5E51D
  FFF5E509  FB521C77F8FF      mov.l   #unk_FFF8771C, r5  ; XREF OUT: 0xFFF8771C:unk_FFF8771C
  FFF5E50F  A8DC              mov.l   0Ch[r5], r4
  FFF5E511  5845              movu.b  [r4], r5
  FFF5E513  6105              cmp     #0, r5
  FFF5E515  10                beq.s   loc_FFF5E51D  ; XREF OUT: 0xFFF5E51D:loc_FFF5E51D
  FFF5E516  EF02              mov.l   sp, r2
  FFF5E518  6601              mov.l   #0, r1
  FFF5E51A  390FFF            bsr.w   sub_FFF5E429  ; XREF OUT: 0xFFF5E429:sub_FFF5E429
loc_FFF5E51D:
  ; XREF IN: 0xFFF5E4CF(Code_Near_Jump), 0xFFF5E503(Code_Near_Jump), 0xFFF5E507(Code_Near_Jump), 0xFFF5E515(Code_Near_Jump)
  FFF5E51D  EF61              mov.l   r6, r1
  FFF5E51F  3F6920            rtsd    #80h, r6-r9
