; ============================================================================
; Function: sub_FFF2207E
; Address:  0xFFF2207E - 0xFFF220CB (size=77 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2A711 (sub_FFF2A711) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2207E:
  ; XREF IN: 0xFFF7F35C(Data_Offset)
  FFF2207E  39A801            bsr.w   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF22081  6612              mov.l   #1, r2
  FFF22083  058E8600          bsr.a   sub_FFF2A711  ; XREF OUT: 0xFFF2A711:sub_FFF2A711
  FFF22087  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF2208D  5845              movu.b  [r4], r5
  FFF2208F  6101              cmp     #0, r1
  FFF22091  211D              bne.b   loc_FFF220AE  ; XREF OUT: 0xFFF220AE:loc_FFF220AE
  FFF22093  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF22099  FB22CB20F2FF      mov.l   #sub_FFF220CB, r2  ; XREF OUT: 0xFFF220CB:sub_FFF220CB
  FFF2209F  6604              mov.l   #0, r4
  FFF220A1  75437D            mov.l   #7Dh, r3 ; '}'
  FFF220A4  755530            cmp     #30h, r5 ; '0'
  FFF220A7  211E              bne.b   loc_FFF220C5  ; XREF OUT: 0xFFF220C5:loc_FFF220C5
  FFF220A9  7543C8            mov.l   #-38h, r3
  FFF220AC  2E19              bra.b   loc_FFF220C5  ; XREF OUT: 0xFFF220C5:loc_FFF220C5
loc_FFF220AE:
  ; XREF IN: 0xFFF22091(Code_Near_Jump)
  FFF220AE  755530            cmp     #30h, r5 ; '0'
  FFF220B1  2111              bne.b   loc_FFF220C2  ; XREF OUT: 0xFFF220C2:loc_FFF220C2
  FFF220B3  6602              mov.l   #0, r2
  FFF220B5  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF220BB  6614              mov.l   #1, r4
  FFF220BD  EF23              mov.l   r2, r3
  FFF220BF  3991CB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF220C2:
  ; XREF IN: 0xFFF220B1(Code_Near_Jump)
  FFF220C2  6621              mov.l   #2, r1
  FFF220C4  02                rts
loc_FFF220C5:
  ; XREF IN: 0xFFF220A7(Code_Near_Jump), 0xFFF220AC(Code_Near_Jump)
  FFF220C5  398BCB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF220C8  6611              mov.l   #1, r1
  FFF220CA  02                rts
