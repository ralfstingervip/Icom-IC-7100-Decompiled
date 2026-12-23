; ============================================================================
; Function: sub_FFF39D11
; Address:  0xFFF39D11 - 0xFFF39D8D (size=124 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
; ============================================================================

sub_FFF39D11:
  ; XREF IN: 0xFFF7F4AC(Data_Offset)
  FFF39D11  7EA6              push.l  r6
  FFF39D13  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF39D19  6626              mov.l   #2, r6
  FFF39D1B  F457              btst    #7, [r5].b
  FFF39D1D  213B              bne.b   loc_FFF39D58  ; XREF OUT: 0xFFF39D58:loc_FFF39D58
  FFF39D1F  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF39D25  F457              btst    #7, [r5].b
  FFF39D27  2131              bne.b   loc_FFF39D58  ; XREF OUT: 0xFFF39D58:loc_FFF39D58
  FFF39D29  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF39D2F  F457              btst    #7, [r5].b
  FFF39D31  2127              bne.b   loc_FFF39D58  ; XREF OUT: 0xFFF39D58:loc_FFF39D58
  FFF39D33  05924700          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF39D37  6101              cmp     #0, r1
  FFF39D39  211F              bne.b   loc_FFF39D58  ; XREF OUT: 0xFFF39D58:loc_FFF39D58
  FFF39D3B  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39D41  F55732            btst    #7, 32h[r5].b
  FFF39D44  2114              bne.b   loc_FFF39D58  ; XREF OUT: 0xFFF39D58:loc_FFF39D58
  FFF39D46  6604              mov.l   #0, r4
  FFF39D48  FB128D9DF3FF      mov.l   #sub_FFF39D8D, r1  ; XREF OUT: 0xFFF39D8D:sub_FFF39D8D
  FFF39D4E  EF43              mov.l   r4, r3
  FFF39D50  EF42              mov.l   r4, r2
  FFF39D52  05FE4EFE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF39D56  2E30              bra.b   loc_FFF39D86  ; XREF OUT: 0xFFF39D86:loc_FFF39D86
loc_FFF39D58:
  ; XREF IN: 0xFFF39D1D(Code_Near_Jump), 0xFFF39D27(Code_Near_Jump), 0xFFF39D31(Code_Near_Jump), 0xFFF39D39(Code_Near_Jump), 0xFFF39D44(Code_Near_Jump)
  FFF39D58  6603              mov.l   #0, r3
  FFF39D5A  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF39D60  6614              mov.l   #1, r4
  FFF39D62  EF32              mov.l   r3, r2
  FFF39D64  05EC4EFE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF39D68  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39D6E  F54732            btst    #7, 32h[r4].b
  FFF39D71  2017              beq.b   loc_FFF39D88  ; XREF OUT: 0xFFF39D88:loc_FFF39D88
  FFF39D73  391804            bsr.w   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF39D76  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39D7C  594532            movu.b  32h[r4], r5
  FFF39D7F  6D95              shll    #19h, r5
  FFF39D81  69C5              shlr    #1Ch, r5
  FFF39D83  6435              and     #3, r5
  FFF39D85  1B                bne.s   loc_FFF39D88  ; XREF OUT: 0xFFF39D88:loc_FFF39D88
loc_FFF39D86:
  ; XREF IN: 0xFFF39D56(Code_Near_Jump)
  FFF39D86  6616              mov.l   #1, r6
loc_FFF39D88:
  ; XREF IN: 0xFFF39D71(Code_Near_Jump), 0xFFF39D85(Code_Near_Jump)
  FFF39D88  EF61              mov.l   r6, r1
  FFF39D8A  3F6601            rtsd    #4, r6-r6
