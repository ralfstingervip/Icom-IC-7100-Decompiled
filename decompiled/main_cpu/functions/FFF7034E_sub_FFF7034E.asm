; ============================================================================
; Function: sub_FFF7034E
; Address:  0xFFF7034E - 0xFFF70362 (size=20 bytes, chunks=1)
; ============================================================================

sub_FFF7034E:
  FFF7034E  EF14              mov.l   r1, r4
  FFF70350  0F                bra.s   loc_FFF70357  ; XREF OUT: 0xFFF70357:loc_FFF70357
loc_FFF70351:
  ; XREF IN: 0xFFF7035B(Code_Near_Jump)
  FFF70351  FD2825            mov.b   [r2+], r5
  FFF70354  FD2015            mov.b   r5, [r1+]
loc_FFF70357:
  ; XREF IN: 0xFFF70350(Code_Near_Jump)
  FFF70357  CC25              mov.b   [r2], r5
  FFF70359  6105              cmp     #0, r5
  FFF7035B  21F6              bne.b   loc_FFF70351  ; XREF OUT: 0xFFF70351:loc_FFF70351
  FFF7035D  C315              mov.b   r5, [r1]
  FFF7035F  EF41              mov.l   r4, r1
  FFF70361  02                rts
