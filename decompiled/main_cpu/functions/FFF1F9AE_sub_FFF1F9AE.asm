; ============================================================================
; Function: sub_FFF1F9AE
; Address:  0xFFF1F9AE - 0xFFF1F9C5 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F9AE:
  ; XREF IN: 0xFFF7F71C(Data_Offset)
  FFF1F9AE  FB22C5F9F1FF      mov.l   #sub_FFF1F9C5, r2  ; XREF OUT: 0xFFF1F9C5:sub_FFF1F9C5
  FFF1F9B4  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1F9BA  6604              mov.l   #0, r4
  FFF1F9BC  7543C8            mov.l   #-38h, r3
  FFF1F9BF  3991F2            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F9C2  6611              mov.l   #1, r1
  FFF1F9C4  02                rts
