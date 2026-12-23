; ============================================================================
; Function: sub_FFF22FC6
; Address:  0xFFF22FC6 - 0xFFF22FD9 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22FC6:
  ; XREF IN: 0xFFF7F50C(Data_Offset)
  FFF22FC6  FB22D92FF2FF      mov.l   #sub_FFF22FD9, r2  ; XREF OUT: 0xFFF22FD9:sub_FFF22FD9
  FFF22FCC  6604              mov.l   #0, r4
  FFF22FCE  754325            mov.l   #25h, r3 ; '%'
  FFF22FD1  EF21              mov.l   r2, r1
  FFF22FD3  397DBC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22FD6  6611              mov.l   #1, r1
  FFF22FD8  02                rts
