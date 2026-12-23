; ============================================================================
; Function: sub_FFF23576
; Address:  0xFFF23576 - 0xFFF2358D (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23576:
  ; XREF IN: 0xFFF7F564(Data_Offset)
  FFF23576  FB228D35F2FF      mov.l   #sub_FFF2358D, r2  ; XREF OUT: 0xFFF2358D:sub_FFF2358D
  FFF2357C  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23582  6604              mov.l   #0, r4
  FFF23584  7543C8            mov.l   #-38h, r3
  FFF23587  39C9B6            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2358A  6611              mov.l   #1, r1
  FFF2358C  02                rts
