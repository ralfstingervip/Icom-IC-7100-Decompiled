; ============================================================================
; Function: sub_FFF23FFD
; Address:  0xFFF23FFD - 0xFFF24012 (size=21 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF15BE8 (sub_FFF15BE8) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF23FFD:
  ; XREF IN: 0xFFF24021(Data_Offset)
  FFF23FFD  05EB1BFF          bsr.a   sub_FFF15BE8  ; XREF OUT: 0xFFF15BE8:sub_FFF15BE8
  FFF24001  6101              cmp     #0, r1
  FFF24003  210C              bne.b   loc_FFF2400F  ; XREF OUT: 0xFFF2400F:loc_FFF2400F
  FFF24005  6611              mov.l   #1, r1
  FFF24007  058005FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF2400B  05FD9D02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF2400F:
  ; XREF IN: 0xFFF24003(Code_Near_Jump)
  FFF2400F  6601              mov.l   #0, r1
  FFF24011  02                rts
