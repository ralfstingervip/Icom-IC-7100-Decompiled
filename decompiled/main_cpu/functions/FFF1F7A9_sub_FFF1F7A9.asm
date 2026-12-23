; ============================================================================
; Function: sub_FFF1F7A9
; Address:  0xFFF1F7A9 - 0xFFF1F7AD (size=4 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F761 (sub_FFF1F761) [Code_Near_Jump]
; ============================================================================

sub_FFF1F7A9:
  ; XREF IN: 0xFFF7F6E4(Data_Offset)
  FFF1F7A9  6601              mov.l   #0, r1
  FFF1F7AB  2EB6              bra.b   sub_FFF1F761  ; XREF OUT: 0xFFF1F761:sub_FFF1F761
