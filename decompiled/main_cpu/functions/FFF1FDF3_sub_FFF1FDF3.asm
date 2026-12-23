; ============================================================================
; Function: sub_FFF1FDF3
; Address:  0xFFF1FDF3 - 0xFFF1FE36 (size=67 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6BE93 (sub_FFF6BE93) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1FDF3:
  ; XREF IN: 0xFFF7F7CC(Data_Offset)
  FFF1FDF3  05A0C004          bsr.a   sub_FFF6BE93  ; XREF OUT: 0xFFF6BE93:sub_FFF6BE93
  FFF1FDF7  6101              cmp     #0, r1
  FFF1FDF9  202B              beq.b   loc_FFF1FE24  ; XREF OUT: 0xFFF1FE24:loc_FFF1FE24
  FFF1FDFB  6111              cmp     #1, r1
  FFF1FDFD  2115              bne.b   loc_FFF1FE12  ; XREF OUT: 0xFFF1FE12:loc_FFF1FE12
  FFF1FDFF  FB2236FEF1FF      mov.l   #sub_FFF1FE36, r2  ; XREF OUT: 0xFFF1FE36:sub_FFF1FE36
  FFF1FE05  6604              mov.l   #0, r4
  FFF1FE07  754325            mov.l   #25h, r3 ; '%'
  FFF1FE0A  EF21              mov.l   r2, r1
  FFF1FE0C  3944EE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FE0F  6611              mov.l   #1, r1
  FFF1FE11  02                rts
loc_FFF1FE12:
  ; XREF IN: 0xFFF1FDFD(Code_Near_Jump)
  FFF1FE12  6602              mov.l   #0, r2
  FFF1FE14  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1FE1A  6614              mov.l   #1, r4
  FFF1FE1C  EF23              mov.l   r2, r3
  FFF1FE1E  3932EE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FE21  6621              mov.l   #2, r1
  FFF1FE23  02                rts
loc_FFF1FE24:
  ; XREF IN: 0xFFF1FDF9(Code_Near_Jump)
  FFF1FE24  6602              mov.l   #0, r2
  FFF1FE26  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1FE2C  6614              mov.l   #1, r4
  FFF1FE2E  EF23              mov.l   r2, r3
  FFF1FE30  3920EE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FE33  6601              mov.l   #0, r1
  FFF1FE35  02                rts
