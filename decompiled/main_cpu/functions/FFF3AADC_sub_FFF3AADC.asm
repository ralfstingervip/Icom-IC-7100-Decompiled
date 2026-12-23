; ============================================================================
; Function: sub_FFF3AADC
; Address:  0xFFF3AADC - 0xFFF3AB3E (size=98 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3ACD7 (sub_FFF3ACD7) [Code_Near_Call]
;   -> 0xFFF1D8BB (sub_FFF1D8BB) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF3AC5E (sub_FFF3AC5E) [Code_Near_Call]
; ============================================================================

sub_FFF3AADC:
  ; XREF IN: 0xFFF7F484(Data_Offset)
  FFF3AADC  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AAE2  5845              movu.b  [r4], r5
  FFF3AAE4  6105              cmp     #0, r5
  FFF3AAE6  201F              beq.b   loc_FFF3AB05  ; XREF OUT: 0xFFF3AB05:loc_FFF3AB05
  FFF3AAE8  39EF01            bsr.w   sub_FFF3ACD7  ; XREF OUT: 0xFFF3ACD7:sub_FFF3ACD7
  FFF3AAEB  05D02DFE          bsr.a   sub_FFF1D8BB  ; XREF OUT: 0xFFF1D8BB:sub_FFF1D8BB
  FFF3AAEF  6101              cmp     #0, r1
  FFF3AAF1  204A              beq.b   loc_FFF3AB3B  ; XREF OUT: 0xFFF3AB3B:loc_FFF3AB3B
  FFF3AAF3  6602              mov.l   #0, r2
  FFF3AAF5  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF3AAFB  6614              mov.l   #1, r4
  FFF3AAFD  EF23              mov.l   r2, r3
  FFF3AAFF  055141FE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF3AB03  2E38              bra.b   loc_FFF3AB3B  ; XREF OUT: 0xFFF3AB3B:loc_FFF3AB3B
loc_FFF3AB05:
  ; XREF IN: 0xFFF3AAE6(Code_Near_Jump)
  FFF3AB05  6612              mov.l   #1, r2
  FFF3AB07  6601              mov.l   #0, r1
  FFF3AB09  395501            bsr.w   sub_FFF3AC5E  ; XREF OUT: 0xFFF3AC5E:sub_FFF3AC5E
  FFF3AB0C  6111              cmp     #1, r1
  FFF3AB0E  211A              bne.b   loc_FFF3AB28  ; XREF OUT: 0xFFF3AB28:loc_FFF3AB28
  FFF3AB10  FB2243ABF3FF      mov.l   #loc_FFF3AB43, r2  ; XREF OUT: 0xFFF3AB43:loc_FFF3AB43
  FFF3AB16  FB123EABF3FF      mov.l   #sub_FFF3AB3E, r1  ; XREF OUT: 0xFFF3AB3E:sub_FFF3AB3E
  FFF3AB1C  6604              mov.l   #0, r4
  FFF3AB1E  7543C8            mov.l   #-38h, r3
  FFF3AB21  052F41FE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF3AB25  6611              mov.l   #1, r1
  FFF3AB27  02                rts
loc_FFF3AB28:
  ; XREF IN: 0xFFF3AB0E(Code_Near_Jump)
  FFF3AB28  6602              mov.l   #0, r2
  FFF3AB2A  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF3AB30  6614              mov.l   #1, r4
  FFF3AB32  EF23              mov.l   r2, r3
  FFF3AB34  051C41FE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF3AB38  6621              mov.l   #2, r1
  FFF3AB3A  02                rts
loc_FFF3AB3B:
  ; XREF IN: 0xFFF3AAF1(Code_Near_Jump), 0xFFF3AB03(Code_Near_Jump)
  FFF3AB3B  6641              mov.l   #4, r1
  FFF3AB3D  02                rts
