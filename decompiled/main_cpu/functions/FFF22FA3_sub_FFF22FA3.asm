; ============================================================================
; Function: sub_FFF22FA3
; Address:  0xFFF22FA3 - 0xFFF22FC6 (size=35 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22FA3:
  ; XREF IN: 0xFFF7F624(Data_Offset)
  FFF22FA3  050611FF          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF22FA7  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF22FAD  5845              movu.b  [r4], r5
  FFF22FAF  755530            cmp     #30h, r5 ; '0'
  FFF22FB2  2111              bne.b   loc_FFF22FC3  ; XREF OUT: 0xFFF22FC3:loc_FFF22FC3
  FFF22FB4  6602              mov.l   #0, r2
  FFF22FB6  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF22FBC  6614              mov.l   #1, r4
  FFF22FBE  EF23              mov.l   r2, r3
  FFF22FC0  3990BC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF22FC3:
  ; XREF IN: 0xFFF22FB2(Code_Near_Jump)
  FFF22FC3  6641              mov.l   #4, r1
  FFF22FC5  02                rts
