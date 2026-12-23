; ============================================================================
; Function: sub_FFF0D661
; Address:  0xFFF0D661 - 0xFFF0D675 (size=20 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF0D661:
  ; XREF IN: 0xFFF7FA6C(Data_Offset)
  FFF0D661  FB2275D6F0FF      mov.l   #sub_FFF0D675, r2  ; XREF OUT: 0xFFF0D675:sub_FFF0D675
  FFF0D667  6604              mov.l   #0, r4
  FFF0D669  754325            mov.l   #25h, r3 ; '%'
  FFF0D66C  EF21              mov.l   r2, r1
  FFF0D66E  05E21501          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF0D672  6611              mov.l   #1, r1
  FFF0D674  02                rts
