; ============================================================================
; Function: sub_FFF70362
; Address:  0xFFF70362 - 0xFFF70372 (size=16 bytes, chunks=1)
; ============================================================================

sub_FFF70362:
  FFF70362  EF14              mov.l   r1, r4
  FFF70364  0B                bra.s   loc_FFF70367  ; XREF OUT: 0xFFF70367:loc_FFF70367
loc_FFF70365:
  ; XREF IN: 0xFFF7036B(Code_Near_Jump)
  FFF70365  6211              add     #1, r1
loc_FFF70367:
  ; XREF IN: 0xFFF70364(Code_Near_Jump)
  FFF70367  CC15              mov.b   [r1], r5
  FFF70369  6105              cmp     #0, r5
  FFF7036B  21FA              bne.b   loc_FFF70365  ; XREF OUT: 0xFFF70365:loc_FFF70365
  FFF7036D  4341              sub     r4, r1
  FFF7036F  5F11              movu.w  r1, r1
  FFF70371  02                rts
