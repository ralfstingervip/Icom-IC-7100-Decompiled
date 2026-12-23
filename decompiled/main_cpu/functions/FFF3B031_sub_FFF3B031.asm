; ============================================================================
; Function: sub_FFF3B031
; Address:  0xFFF3B031 - 0xFFF3B037 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Jump]
; ============================================================================

sub_FFF3B031:
  ; XREF IN: 0xFFF860E8(Data_Offset)
  FFF3B031  6611              mov.l   #1, r1
  FFF3B033  0426D7FE          bra.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
