; ============================================================================
; Function: sub_FFF1F667
; Address:  0xFFF1F667 - 0xFFF1F67E (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F667:
  ; XREF IN: 0xFFF7F6C4(Data_Offset)
  FFF1F667  FB227EF6F1FF      mov.l   #sub_FFF1F67E, r2  ; XREF OUT: 0xFFF1F67E:sub_FFF1F67E
  FFF1F66D  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1F673  6604              mov.l   #0, r4
  FFF1F675  7543C8            mov.l   #-38h, r3
  FFF1F678  39D8F5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F67B  6611              mov.l   #1, r1
  FFF1F67D  02                rts
