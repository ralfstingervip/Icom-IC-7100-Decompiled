; ============================================================================
; Function: sub_FFF2423E
; Address:  0xFFF2423E - 0xFFF2426B (size=45 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1681D (sub_FFF1681D) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2423E:
  ; XREF IN: 0xFFF7F9EC(Data_Offset)
  FFF2423E  05DF25FF          bsr.a   sub_FFF1681D  ; XREF OUT: 0xFFF1681D:sub_FFF1681D
  FFF24242  6101              cmp     #0, r1
  FFF24244  2014              beq.b   loc_FFF24258  ; XREF OUT: 0xFFF24258:loc_FFF24258
  FFF24246  6602              mov.l   #0, r2
  FFF24248  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF2424E  6614              mov.l   #1, r4
  FFF24250  EF23              mov.l   r2, r3
  FFF24252  39FEA9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF24255  6621              mov.l   #2, r1
  FFF24257  02                rts
loc_FFF24258:
  ; XREF IN: 0xFFF24244(Code_Near_Jump)
  FFF24258  FB222942F2FF      mov.l   #sub_FFF24229, r2  ; XREF OUT: 0xFFF24229:sub_FFF24229
  FFF2425E  6604              mov.l   #0, r4
  FFF24260  754325            mov.l   #25h, r3 ; '%'
  FFF24263  EF21              mov.l   r2, r1
  FFF24265  39EBA9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF24268  6611              mov.l   #1, r1
  FFF2426A  02                rts
