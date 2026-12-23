; ============================================================================
; Function: sub_FFF22FEC
; Address:  0xFFF22FEC - 0xFFF22FFF (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22FEC:
  ; XREF IN: 0xFFF7F534(Data_Offset)
  FFF22FEC  FB22FF2FF2FF      mov.l   #sub_FFF22FFF, r2  ; XREF OUT: 0xFFF22FFF:sub_FFF22FFF
  FFF22FF2  6604              mov.l   #0, r4
  FFF22FF4  754325            mov.l   #25h, r3 ; '%'
  FFF22FF7  EF21              mov.l   r2, r1
  FFF22FF9  3957BC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22FFC  6611              mov.l   #1, r1
  FFF22FFE  02                rts
