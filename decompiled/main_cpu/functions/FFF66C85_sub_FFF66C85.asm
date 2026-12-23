; ============================================================================
; Function: sub_FFF66C85
; Address:  0xFFF66C85 - 0xFFF66CAF (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66CDF (sub_FFF66CAF) [Code_Near_Call]
; ============================================================================

sub_FFF66C85:
  ; XREF IN: 0xFFF66CDF(Code_Near_Call)
  FFF66C85  EF14              mov.l   r1, r4
  FFF66C87  5815              movu.b  [r1], r5
  FFF66C89  6601              mov.l   #0, r1
  FFF66C8B  6105              cmp     #0, r5
  FFF66C8D  2011              beq.b   loc_FFF66C9E  ; XREF OUT: 0xFFF66C9E:loc_FFF66C9E
  FFF66C8F  5B22              movu.b  r2, r2
  FFF66C91  6102              cmp     #0, r2
  FFF66C93  211B              bne.b   loc_FFF66CAE  ; XREF OUT: 0xFFF66CAE:loc_FFF66CAE
  FFF66C95  B04D              movu.b  1[r4], r5
  FFF66C97  6105              cmp     #0, r5
  FFF66C99  2013              beq.b   loc_FFF66CAC  ; XREF OUT: 0xFFF66CAC:loc_FFF66CAC
  FFF66C9B  6621              mov.l   #2, r1
  FFF66C9D  02                rts
loc_FFF66C9E:
  ; XREF IN: 0xFFF66C8D(Code_Near_Jump)
  FFF66C9E  B0CD              movu.b  3[r4], r5
  FFF66CA0  6105              cmp     #0, r5
  FFF66CA2  200C              beq.b   loc_FFF66CAE  ; XREF OUT: 0xFFF66CAE:loc_FFF66CAE
  FFF66CA4  B0C5              movu.b  2[r4], r5
  FFF66CA6  6105              cmp     #0, r5
  FFF66CA8  14                beq.s   loc_FFF66CAC  ; XREF OUT: 0xFFF66CAC:loc_FFF66CAC
  FFF66CA9  6611              mov.l   #1, r1
  FFF66CAB  02                rts
loc_FFF66CAC:
  ; XREF IN: 0xFFF66C99(Code_Near_Jump), 0xFFF66CA8(Code_Near_Jump)
  FFF66CAC  6631              mov.l   #3, r1
loc_FFF66CAE:
  ; XREF IN: 0xFFF66C93(Code_Near_Jump), 0xFFF66CA2(Code_Near_Jump)
  FFF66CAE  02                rts
