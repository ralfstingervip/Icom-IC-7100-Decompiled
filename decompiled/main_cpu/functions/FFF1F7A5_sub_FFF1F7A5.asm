; ============================================================================
; Function: sub_FFF1F7A5
; Address:  0xFFF1F7A5 - 0xFFF1F7A9 (size=4 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F761 (sub_FFF1F761) [Code_Near_Jump]
; ============================================================================

sub_FFF1F7A5:
  ; XREF IN: 0xFFF7F6DC(Data_Offset)
  FFF1F7A5  6611              mov.l   #1, r1
  FFF1F7A7  2EBA              bra.b   sub_FFF1F761  ; XREF OUT: 0xFFF1F761:sub_FFF1F761
