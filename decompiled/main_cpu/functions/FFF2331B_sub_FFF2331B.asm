; ============================================================================
; Function: sub_FFF2331B
; Address:  0xFFF2331B - 0xFFF2332F (size=175 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF2337F (sub_FFF2332F) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF2331B..0xFFF2332F ---
sub_FFF2331B:
  ; XREF IN: 0xFFF2337F(Code_Near_Call), 0xFFF7F4A4(Data_Offset)
  FFF2331B  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF23321  5845              movu.b  [r4], r5
  FFF23323  6611              mov.l   #1, r1
  FFF23325  755530            cmp     #30h, r5 ; '0'
  FFF23328  13                beq.s   loc_FFF2332B  ; XREF OUT: 0xFFF2332B:loc_FFF2332B
  FFF23329  6601              mov.l   #0, r1
loc_FFF2332B:
  ; XREF IN: 0xFFF23328(Code_Near_Jump)
  FFF2332B  04ED6801          bra.a   loc_FFF39C18  ; XREF OUT: 0xFFF39C18:loc_FFF39C18
; --- Chunk 0xFFF39C18..0xFFF39CB3 ---
loc_FFF39C18:
  ; XREF IN: 0xFFF2332B(Code_Near_Jump)
  FFF39C18  6E67              pushm   r6-r7
  FFF39C1A  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF39C20  5B16              movu.b  r1, r6
  FFF39C22  6627              mov.l   #2, r7
  FFF39C24  F457              btst    #7, [r5].b
  FFF39C26  2151              bne.b   loc_FFF39C77  ; XREF OUT: 0xFFF39C77:loc_FFF39C77
  FFF39C28  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF39C2E  F457              btst    #7, [r5].b
  FFF39C30  2147              bne.b   loc_FFF39C77  ; XREF OUT: 0xFFF39C77:loc_FFF39C77
  FFF39C32  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF39C38  F457              btst    #7, [r5].b
  FFF39C3A  213D              bne.b   loc_FFF39C77  ; XREF OUT: 0xFFF39C77:loc_FFF39C77
  FFF39C3C  05894800          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF39C40  6101              cmp     #0, r1
  FFF39C42  2135              bne.b   loc_FFF39C77  ; XREF OUT: 0xFFF39C77:loc_FFF39C77
  FFF39C44  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39C4A  F55732            btst    #7, 32h[r5].b
  FFF39C4D  212A              bne.b   loc_FFF39C77  ; XREF OUT: 0xFFF39C77:loc_FFF39C77
  FFF39C4F  FB22F79CF3FF      mov.l   #sub_FFF39CF7, r2  ; XREF OUT: 0xFFF39CF7:sub_FFF39CF7
  FFF39C55  6106              cmp     #0, r6
  FFF39C57  210F              bne.b   loc_FFF39C66  ; XREF OUT: 0xFFF39C66:loc_FFF39C66
  FFF39C59  FB12D59CF3FF      mov.l   #sub_FFF39CD5, r1  ; XREF OUT: 0xFFF39CD5:sub_FFF39CD5
  FFF39C5F  6604              mov.l   #0, r4
  FFF39C61  75437D            mov.l   #7Dh, r3 ; '}'
  FFF39C64  2E0D              bra.b   loc_FFF39C71  ; XREF OUT: 0xFFF39C71:loc_FFF39C71
loc_FFF39C66:
  ; XREF IN: 0xFFF39C57(Code_Near_Jump)
  FFF39C66  FB12B39CF3FF      mov.l   #sub_FFF39CB3, r1  ; XREF OUT: 0xFFF39CB3:sub_FFF39CB3
  FFF39C6C  6604              mov.l   #0, r4
  FFF39C6E  7543C8            mov.l   #-38h, r3
loc_FFF39C71:
  ; XREF IN: 0xFFF39C64(Code_Near_Jump)
  FFF39C71  05DF4FFE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF39C75  2E37              bra.b   loc_FFF39CAC  ; XREF OUT: 0xFFF39CAC:loc_FFF39CAC
loc_FFF39C77:
  ; XREF IN: 0xFFF39C26(Code_Near_Jump), 0xFFF39C30(Code_Near_Jump), 0xFFF39C3A(Code_Near_Jump), 0xFFF39C42(Code_Near_Jump), 0xFFF39C4D(Code_Near_Jump)
  FFF39C77  6106              cmp     #0, r6
  FFF39C79  2012              beq.b   loc_FFF39C8B  ; XREF OUT: 0xFFF39C8B:loc_FFF39C8B
  FFF39C7B  6602              mov.l   #0, r2
  FFF39C7D  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF39C83  6614              mov.l   #1, r4
  FFF39C85  EF23              mov.l   r2, r3
  FFF39C87  05C94FFE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF39C8B:
  ; XREF IN: 0xFFF39C79(Code_Near_Jump)
  FFF39C8B  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39C91  F55732            btst    #7, 32h[r5].b
  FFF39C94  201A              beq.b   loc_FFF39CAE  ; XREF OUT: 0xFFF39CAE:loc_FFF39CAE
  FFF39C96  39F504            bsr.w   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF39C99  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39C9F  595432            movu.b  32h[r5], r4
  FFF39CA2  FDD945            shll    #19h, r4, r5
  FFF39CA5  69C5              shlr    #1Ch, r5
  FFF39CA7  6435              and     #3, r5
  FFF39CA9  6105              cmp     #0, r5
  FFF39CAB  13                beq.s   loc_FFF39CAE  ; XREF OUT: 0xFFF39CAE:loc_FFF39CAE
loc_FFF39CAC:
  ; XREF IN: 0xFFF39C75(Code_Near_Jump)
  FFF39CAC  6617              mov.l   #1, r7
loc_FFF39CAE:
  ; XREF IN: 0xFFF39C94(Code_Near_Jump), 0xFFF39CAB(Code_Near_Jump)
  FFF39CAE  EF71              mov.l   r7, r1
  FFF39CB0  3F6702            rtsd    #8, r6-r7
