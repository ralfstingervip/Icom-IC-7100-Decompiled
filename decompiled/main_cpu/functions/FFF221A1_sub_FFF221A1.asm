; ============================================================================
; Function: sub_FFF221A1
; Address:  0xFFF221A1 - 0xFFF221E4 (size=67 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2A950 (sub_FFF2A950) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF221A1:
  ; XREF IN: 0xFFF7F364(Data_Offset)
  FFF221A1  6E67              pushm   r6-r7
  FFF221A3  398300            bsr.w   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF221A6  6612              mov.l   #1, r2
  FFF221A8  05A88700          bsr.a   sub_FFF2A950  ; XREF OUT: 0xFFF2A950:sub_FFF2A950
  FFF221AC  6626              mov.l   #2, r6
  FFF221AE  FB720BEDF1FF      mov.l   #sub_FFF1ED0B, r7  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF221B4  6101              cmp     #0, r1
  FFF221B6  211E              bne.b   loc_FFF221D4  ; XREF OUT: 0xFFF221D4:loc_FFF221D4
  FFF221B8  05104C01          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF221BC  6101              cmp     #0, r1
  FFF221BE  2116              bne.b   loc_FFF221D4  ; XREF OUT: 0xFFF221D4:loc_FFF221D4
  FFF221C0  FB22E421F2FF      mov.l   #sub_FFF221E4, r2  ; XREF OUT: 0xFFF221E4:sub_FFF221E4
  FFF221C6  6604              mov.l   #0, r4
  FFF221C8  7543C8            mov.l   #-38h, r3
  FFF221CB  EF71              mov.l   r7, r1
  FFF221CD  3983CA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF221D0  6616              mov.l   #1, r6
  FFF221D2  2E0D              bra.b   loc_FFF221DF  ; XREF OUT: 0xFFF221DF:loc_FFF221DF
loc_FFF221D4:
  ; XREF IN: 0xFFF221B6(Code_Near_Jump), 0xFFF221BE(Code_Near_Jump)
  FFF221D4  6602              mov.l   #0, r2
  FFF221D6  6614              mov.l   #1, r4
  FFF221D8  EF23              mov.l   r2, r3
  FFF221DA  EF71              mov.l   r7, r1
  FFF221DC  3974CA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF221DF:
  ; XREF IN: 0xFFF221D2(Code_Near_Jump)
  FFF221DF  EF61              mov.l   r6, r1
  FFF221E1  3F6702            rtsd    #8, r6-r7
