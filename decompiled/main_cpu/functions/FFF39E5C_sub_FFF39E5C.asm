; ============================================================================
; Function: sub_FFF39E5C
; Address:  0xFFF39E5C - 0xFFF39EB9 (size=93 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF39EB9 (sub_FFF39EB9) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF39E5C:
  ; XREF IN: 0xFFF7F4C4(Data_Offset)
  FFF39E5C  7EA6              push.l  r6
  FFF39E5E  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39E64  F5F732            btst    #7, 32h[r15].b
  FFF39E67  2012              beq.b   loc_FFF39E79  ; XREF OUT: 0xFFF39E79:loc_FFF39E79
  FFF39E69  59F432            movu.b  32h[r15], r4
  FFF39E6C  6626              mov.l   #2, r6
  FFF39E6E  FDD945            shll    #19h, r4, r5
  FFF39E71  69C5              shlr    #1Ch, r5
  FFF39E73  6435              and     #3, r5
  FFF39E75  6105              cmp     #0, r5
  FFF39E77  212D              bne.b   loc_FFF39EA4  ; XREF OUT: 0xFFF39EA4:loc_FFF39EA4
loc_FFF39E79:
  ; XREF IN: 0xFFF39E67(Code_Near_Jump)
  FFF39E79  59F131            movu.b  31h[r15], r1
  FFF39E7C  6614              mov.l   #1, r4
  FFF39E7E  6851              shlr    #5, r1
  FFF39E80  6663              mov.l   #6, r3
  FFF39E82  6602              mov.l   #0, r2
  FFF39E84  5B11              movu.b  r1, r1
  FFF39E86  05D80DFE          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF39E8A  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39E90  59F531            movu.b  31h[r15], r5
  FFF39E93  6471              and     #7, r1
  FFF39E95  75251F            and     #1Fh, r5
  FFF39E98  6C51              shll    #5, r1
  FFF39E9A  5715              or      r1, r5
  FFF39E9C  C7F531            mov.b   r5, 31h[r15]
  FFF39E9F  391A00            bsr.w   sub_FFF39EB9  ; XREF OUT: 0xFFF39EB9:sub_FFF39EB9
  FFF39EA2  6616              mov.l   #1, r6
loc_FFF39EA4:
  ; XREF IN: 0xFFF39E77(Code_Near_Jump)
  FFF39EA4  6602              mov.l   #0, r2
  FFF39EA6  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF39EAC  6614              mov.l   #1, r4
  FFF39EAE  EF23              mov.l   r2, r3
  FFF39EB0  05A04DFE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF39EB4  EF61              mov.l   r6, r1
  FFF39EB6  3F6601            rtsd    #4, r6-r6
