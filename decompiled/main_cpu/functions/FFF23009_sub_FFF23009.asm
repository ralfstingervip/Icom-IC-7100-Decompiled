; ============================================================================
; Function: sub_FFF23009
; Address:  0xFFF23009 - 0xFFF2301C (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23009:
  ; XREF IN: 0xFFF7F514(Data_Offset)
  FFF23009  FB221C30F2FF      mov.l   #sub_FFF2301C, r2  ; XREF OUT: 0xFFF2301C:sub_FFF2301C
  FFF2300F  6604              mov.l   #0, r4
  FFF23011  754325            mov.l   #25h, r3 ; '%'
  FFF23014  EF21              mov.l   r2, r1
  FFF23016  393ABC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23019  6611              mov.l   #1, r1
  FFF2301B  02                rts
