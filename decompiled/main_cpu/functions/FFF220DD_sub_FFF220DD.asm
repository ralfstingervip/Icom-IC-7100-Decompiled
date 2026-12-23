; ============================================================================
; Function: sub_FFF220DD
; Address:  0xFFF220DD - 0xFFF22147 (size=106 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF22189 (sub_FFF22189) [Code_Near_Call]
;   -> 0xFFF2A98E (sub_FFF2A98E) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF220DD:
  ; XREF IN: 0xFFF7F36C(Data_Offset)
  FFF220DD  6E68              pushm   r6-r8
  FFF220DF  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF220E5  5C47              movu.w  [r4], r7
  FFF220E7  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF220ED  5C48              movu.w  [r4], r8
  FFF220EF  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF220F5  5A45B105          movu.b  5B1h[r4], r5
  FFF220F9  6626              mov.l   #2, r6
  FFF220FB  6A27              shar    #2, r7
  FFF220FD  6A28              shar    #2, r8
  FFF220FF  6105              cmp     #0, r5
  FFF22101  2141              bne.b   loc_FFF22142  ; XREF OUT: 0xFFF22142:loc_FFF22142
  FFF22103  05C54C01          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF22107  6101              cmp     #0, r1
  FFF22109  2139              bne.b   loc_FFF22142  ; XREF OUT: 0xFFF22142:loc_FFF22142
  FFF2210B  397E00            bsr.w   sub_FFF22189  ; XREF OUT: 0xFFF22189:sub_FFF22189
  FFF2210E  6612              mov.l   #1, r2
  FFF22110  057E8800          bsr.a   sub_FFF2A98E  ; XREF OUT: 0xFFF2A98E:sub_FFF2A98E
  FFF22114  6101              cmp     #0, r1
  FFF22116  212C              bne.b   loc_FFF22142  ; XREF OUT: 0xFFF22142:loc_FFF22142
  FFF22118  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2211E  B94D              movu.w  0Ah[r4], r5
  FFF22120  755529            cmp     #29h, r5 ; ')'
  FFF22123  19                bne.s   loc_FFF2212C  ; XREF OUT: 0xFFF2212C:loc_FFF2212C
  FFF22124  5F74              movu.w  r7, r4
  FFF22126  5F85              movu.w  r8, r5
  FFF22128  4754              cmp     r5, r4
  FFF2212A  2118              bne.b   loc_FFF22142  ; XREF OUT: 0xFFF22142:loc_FFF22142
loc_FFF2212C:
  ; XREF IN: 0xFFF22123(Code_Near_Jump)
  FFF2212C  FB224721F2FF      mov.l   #sub_FFF22147, r2  ; XREF OUT: 0xFFF22147:sub_FFF22147
  FFF22132  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF22138  6604              mov.l   #0, r4
  FFF2213A  75437D            mov.l   #7Dh, r3 ; '}'
  FFF2213D  3913CB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22140  6616              mov.l   #1, r6
loc_FFF22142:
  ; XREF IN: 0xFFF22101(Code_Near_Jump), 0xFFF22109(Code_Near_Jump), 0xFFF22116(Code_Near_Jump), 0xFFF2212A(Code_Near_Jump)
  FFF22142  EF61              mov.l   r6, r1
  FFF22144  3F6803            rtsd    #0Ch, r6-r8
