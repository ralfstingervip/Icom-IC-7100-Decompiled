; ============================================================================
; Function: sub_FFF23411
; Address:  0xFFF23411 - 0xFFF23449 (size=56 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2AAC9 (sub_FFF2AAC9) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23411:
  ; XREF IN: 0xFFF7F58C(Data_Offset)
  FFF23411  3915EE            bsr.w   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF23414  6613              mov.l   #1, r3
  FFF23416  6622              mov.l   #2, r2
  FFF23418  05B17600          bsr.a   sub_FFF2AAC9  ; XREF OUT: 0xFFF2AAC9:sub_FFF2AAC9
  FFF2341C  6101              cmp     #0, r1
  FFF2341E  2014              beq.b   loc_FFF23432  ; XREF OUT: 0xFFF23432:loc_FFF23432
  FFF23420  6602              mov.l   #0, r2
  FFF23422  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23428  6614              mov.l   #1, r4
  FFF2342A  EF23              mov.l   r2, r3
  FFF2342C  3924B8            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2342F  6621              mov.l   #2, r1
  FFF23431  02                rts
loc_FFF23432:
  ; XREF IN: 0xFFF2341E(Code_Near_Jump)
  FFF23432  FB225734F2FF      mov.l   #sub_FFF23457, r2  ; XREF OUT: 0xFFF23457:sub_FFF23457
  FFF23438  FB124934F2FF      mov.l   #sub_FFF23449, r1  ; XREF OUT: 0xFFF23449:sub_FFF23449
  FFF2343E  6604              mov.l   #0, r4
  FFF23440  7543C8            mov.l   #-38h, r3
  FFF23443  390DB8            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23446  6611              mov.l   #1, r1
  FFF23448  02                rts
