; ============================================================================
; Function: sub_FFF24229
; Address:  0xFFF24229 - 0xFFF2423E (size=21 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF166C2 (sub_FFF166C2) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF24229:
  ; XREF IN: 0xFFF24258(Data_Offset)
  FFF24229  059924FF          bsr.a   sub_FFF166C2  ; XREF OUT: 0xFFF166C2:sub_FFF166C2
  FFF2422D  6101              cmp     #0, r1
  FFF2422F  210C              bne.b   loc_FFF2423B  ; XREF OUT: 0xFFF2423B:loc_FFF2423B
  FFF24231  6611              mov.l   #1, r1
  FFF24233  055403FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF24237  05D19B02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF2423B:
  ; XREF IN: 0xFFF2422F(Code_Near_Jump)
  FFF2423B  6601              mov.l   #0, r1
  FFF2423D  02                rts
