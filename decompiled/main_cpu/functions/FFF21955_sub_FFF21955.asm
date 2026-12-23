; ============================================================================
; Function: sub_FFF21955
; Address:  0xFFF21955 - 0xFFF219FD (size=168 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF219FD (sub_FFF219FD) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF21955:
  ; XREF IN: 0xFFF7F444(Data_Offset)
  FFF21955  7EA6              push.l  r6
  FFF21957  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2195D  5A45B105          movu.b  5B1h[r4], r5
  FFF21961  6626              mov.l   #2, r6
  FFF21963  6105              cmp     #0, r5
  FFF21965  3B9300            bne.w   loc_FFF219F8  ; XREF OUT: 0xFFF219F8:loc_FFF219F8
  FFF21968  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2196E  F457              btst    #7, [r5].b
  FFF21970  216C              bne.b   loc_FFF219DC  ; XREF OUT: 0xFFF219DC:loc_FFF219DC
  FFF21972  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF21978  5845              movu.b  [r4], r5
  FFF2197A  6105              cmp     #0, r5
  FFF2197C  2160              bne.b   loc_FFF219DC  ; XREF OUT: 0xFFF219DC:loc_FFF219DC
  FFF2197E  395FBD            bsr.w   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF21981  6151              cmp     #5, r1
  FFF21983  210C              bne.b   loc_FFF2198F  ; XREF OUT: 0xFFF2198F:loc_FFF2198F
  FFF21985  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2198B  F457              btst    #7, [r5].b
  FFF2198D  214F              bne.b   loc_FFF219DC  ; XREF OUT: 0xFFF219DC:loc_FFF219DC
loc_FFF2198F:
  ; XREF IN: 0xFFF21983(Code_Near_Jump)
  FFF2198F  394EBD            bsr.w   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF21992  6141              cmp     #4, r1
  FFF21994  2125              bne.b   loc_FFF219B9  ; XREF OUT: 0xFFF219B9:loc_FFF219B9
  FFF21996  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF2199C  5845              movu.b  [r4], r5
  FFF2199E  FB12FD19F2FF      mov.l   #sub_FFF219FD, r1  ; XREF OUT: 0xFFF219FD:sub_FFF219FD
  FFF219A4  FB22D01BF2FF      mov.l   #sub_FFF21BD0, r2  ; XREF OUT: 0xFFF21BD0:sub_FFF21BD0
  FFF219AA  6604              mov.l   #0, r4
  FFF219AC  7543C8            mov.l   #-38h, r3
  FFF219AF  755530            cmp     #30h, r5 ; '0'
  FFF219B2  2023              beq.b   loc_FFF219D5  ; XREF OUT: 0xFFF219D5:loc_FFF219D5
  FFF219B4  75437D            mov.l   #7Dh, r3 ; '}'
  FFF219B7  2E1E              bra.b   loc_FFF219D5  ; XREF OUT: 0xFFF219D5:loc_FFF219D5
loc_FFF219B9:
  ; XREF IN: 0xFFF21994(Code_Near_Jump)
  FFF219B9  394400            bsr.w   sub_FFF219FD  ; XREF OUT: 0xFFF219FD:sub_FFF219FD
  FFF219BC  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF219C2  5845              movu.b  [r4], r5
  FFF219C4  755530            cmp     #30h, r5 ; '0'
  FFF219C7  2111              bne.b   loc_FFF219D8  ; XREF OUT: 0xFFF219D8:loc_FFF219D8
  FFF219C9  6602              mov.l   #0, r2
  FFF219CB  EF23              mov.l   r2, r3
  FFF219CD  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF219D3  6614              mov.l   #1, r4
loc_FFF219D5:
  ; XREF IN: 0xFFF219B2(Code_Near_Jump), 0xFFF219B7(Code_Near_Jump)
  FFF219D5  397BD2            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF219D8:
  ; XREF IN: 0xFFF219C7(Code_Near_Jump)
  FFF219D8  6616              mov.l   #1, r6
  FFF219DA  2E1E              bra.b   loc_FFF219F8  ; XREF OUT: 0xFFF219F8:loc_FFF219F8
loc_FFF219DC:
  ; XREF IN: 0xFFF21970(Code_Near_Jump), 0xFFF2197C(Code_Near_Jump), 0xFFF2198D(Code_Near_Jump)
  FFF219DC  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF219E2  5845              movu.b  [r4], r5
  FFF219E4  755530            cmp     #30h, r5 ; '0'
  FFF219E7  2111              bne.b   loc_FFF219F8  ; XREF OUT: 0xFFF219F8:loc_FFF219F8
  FFF219E9  6602              mov.l   #0, r2
  FFF219EB  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF219F1  6614              mov.l   #1, r4
  FFF219F3  EF23              mov.l   r2, r3
  FFF219F5  395BD2            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF219F8:
  ; XREF IN: 0xFFF21965(Code_Near_Jump), 0xFFF219DA(Code_Near_Jump), 0xFFF219E7(Code_Near_Jump)
  FFF219F8  EF61              mov.l   r6, r1
  FFF219FA  3F6601            rtsd    #4, r6-r6
