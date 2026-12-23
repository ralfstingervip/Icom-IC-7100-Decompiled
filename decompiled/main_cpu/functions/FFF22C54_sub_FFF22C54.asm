; ============================================================================
; Function: sub_FFF22C54
; Address:  0xFFF22C54 - 0xFFF22C67 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22C54:
  ; XREF IN: 0xFFF7F4E4(Data_Offset)
  FFF22C54  FB22672CF2FF      mov.l   #sub_FFF22C67, r2  ; XREF OUT: 0xFFF22C67:sub_FFF22C67
  FFF22C5A  6604              mov.l   #0, r4
  FFF22C5C  754325            mov.l   #25h, r3 ; '%'
  FFF22C5F  EF21              mov.l   r2, r1
  FFF22C61  39EFBF            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22C64  6611              mov.l   #1, r1
  FFF22C66  02                rts
