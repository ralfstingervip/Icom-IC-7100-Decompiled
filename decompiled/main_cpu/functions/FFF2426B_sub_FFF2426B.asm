; ============================================================================
; Function: sub_FFF2426B
; Address:  0xFFF2426B - 0xFFF2427C (size=17 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF16812 (sub_FFF16812) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF2426B:
  ; XREF IN: 0xFFF2427C(Data_Offset)
  FFF2426B  05A725FF          bsr.a   sub_FFF16812  ; XREF OUT: 0xFFF16812:sub_FFF16812
  FFF2426F  6611              mov.l   #1, r1
  FFF24271  051603FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF24275  05939B02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF24279  6601              mov.l   #0, r1
  FFF2427B  02                rts
