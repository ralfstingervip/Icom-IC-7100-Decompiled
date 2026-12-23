; ============================================================================
; Function: sub_FFF70319
; Address:  0xFFF70319 - 0xFFF70336 (size=29 bytes, chunks=1)
; ============================================================================

sub_FFF70319:
  FFF70319  EF14              mov.l   r1, r4
  FFF7031B  0B                bra.s   loc_FFF7031E  ; XREF OUT: 0xFFF7031E:loc_FFF7031E
loc_FFF7031C:
  ; XREF IN: 0xFFF70322(Code_Near_Jump)
  FFF7031C  6211              add     #1, r1
loc_FFF7031E:
  ; XREF IN: 0xFFF7031B(Code_Near_Jump)
  FFF7031E  CC15              mov.b   [r1], r5
  FFF70320  6105              cmp     #0, r5
  FFF70322  21FA              bne.b   loc_FFF7031C  ; XREF OUT: 0xFFF7031C:loc_FFF7031C
  FFF70324  0F                bra.s   loc_FFF7032B  ; XREF OUT: 0xFFF7032B:loc_FFF7032B
loc_FFF70325:
  ; XREF IN: 0xFFF7032F(Code_Near_Jump)
  FFF70325  FD2825            mov.b   [r2+], r5
  FFF70328  FD2015            mov.b   r5, [r1+]
loc_FFF7032B:
  ; XREF IN: 0xFFF70324(Code_Near_Jump)
  FFF7032B  CC25              mov.b   [r2], r5
  FFF7032D  6105              cmp     #0, r5
  FFF7032F  21F6              bne.b   loc_FFF70325  ; XREF OUT: 0xFFF70325:loc_FFF70325
  FFF70331  C315              mov.b   r5, [r1]
  FFF70333  EF41              mov.l   r4, r1
  FFF70335  02                rts
