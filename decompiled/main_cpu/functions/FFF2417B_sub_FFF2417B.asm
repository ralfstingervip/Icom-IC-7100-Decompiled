; ============================================================================
; Function: sub_FFF2417B
; Address:  0xFFF2417B - 0xFFF2418E (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2417B:
  ; XREF IN: 0xFFF7F9BC(Data_Offset)
  FFF2417B  FB226A41F2FF      mov.l   #sub_FFF2416A, r2  ; XREF OUT: 0xFFF2416A:sub_FFF2416A
  FFF24181  6604              mov.l   #0, r4
  FFF24183  754325            mov.l   #25h, r3 ; '%'
  FFF24186  EF21              mov.l   r2, r1
  FFF24188  39C8AA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2418B  6611              mov.l   #1, r1
  FFF2418D  02                rts
