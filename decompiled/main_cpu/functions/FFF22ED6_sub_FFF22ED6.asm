; ============================================================================
; Function: sub_FFF22ED6
; Address:  0xFFF22ED6 - 0xFFF22EED (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22ED6:
  ; XREF IN: 0xFFF7F5F4(Data_Offset)
  FFF22ED6  FB22ED2EF2FF      mov.l   #sub_FFF22EED, r2  ; XREF OUT: 0xFFF22EED:sub_FFF22EED
  FFF22EDC  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF22EE2  6604              mov.l   #0, r4
  FFF22EE4  7543C8            mov.l   #-38h, r3
  FFF22EE7  3969BD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22EEA  6611              mov.l   #1, r1
  FFF22EEC  02                rts
