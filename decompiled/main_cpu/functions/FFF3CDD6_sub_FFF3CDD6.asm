; ============================================================================
; Function: sub_FFF3CDD6
; Address:  0xFFF3CDD6 - 0xFFF3CDEE (size=24 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF3CDD6:
  ; XREF IN: 0xFFF7F63C(Data_Offset)
  FFF3CDD6  FB22EECDF3FF      mov.l   #sub_FFF3CDEE, r2  ; XREF OUT: 0xFFF3CDEE:sub_FFF3CDEE
  FFF3CDDC  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF3CDE2  6604              mov.l   #0, r4
  FFF3CDE4  7543C8            mov.l   #-38h, r3
  FFF3CDE7  05691EFE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF3CDEB  6611              mov.l   #1, r1
  FFF3CDED  02                rts
