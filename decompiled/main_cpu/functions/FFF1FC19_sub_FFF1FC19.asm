; ============================================================================
; Function: sub_FFF1FC19
; Address:  0xFFF1FC19 - 0xFFF1FC30 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1FC19:
  ; XREF IN: 0xFFF7F784(Data_Offset)
  FFF1FC19  FB223FFCF1FF      mov.l   #sub_FFF1FC3F, r2  ; XREF OUT: 0xFFF1FC3F:sub_FFF1FC3F
  FFF1FC1F  FB1230FCF1FF      mov.l   #sub_FFF1FC30, r1  ; XREF OUT: 0xFFF1FC30:sub_FFF1FC30
  FFF1FC25  6604              mov.l   #0, r4
  FFF1FC27  7543C8            mov.l   #-38h, r3
  FFF1FC2A  3926F0            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FC2D  6611              mov.l   #1, r1
  FFF1FC2F  02                rts
