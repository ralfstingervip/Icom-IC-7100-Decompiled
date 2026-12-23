; ============================================================================
; Function: sub_FFF1FE8E
; Address:  0xFFF1FE8E - 0xFFF1FEA5 (size=23 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6BEEC (sub_FFF6BEEC) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1FE8E:
  ; XREF IN: 0xFFF7F7D4(Data_Offset)
  FFF1FE8E  055EC004          bsr.a   sub_FFF6BEEC  ; XREF OUT: 0xFFF6BEEC:sub_FFF6BEEC
  FFF1FE92  FB22A5FEF1FF      mov.l   #sub_FFF1FEA5, r2  ; XREF OUT: 0xFFF1FEA5:sub_FFF1FEA5
  FFF1FE98  6614              mov.l   #1, r4
  FFF1FE9A  754325            mov.l   #25h, r3 ; '%'
  FFF1FE9D  EF21              mov.l   r2, r1
  FFF1FE9F  39B1ED            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FEA2  6611              mov.l   #1, r1
  FFF1FEA4  02                rts
