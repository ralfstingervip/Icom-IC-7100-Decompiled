; ============================================================================
; Function: sub_FFF7033F
; Address:  0xFFF7033F - 0xFFF7034E (size=23 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF70336 (sub_FFF70336) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF7033F..0xFFF7034E ---
sub_FFF7033F:
  ; XREF IN: 0xFFF70336(Code_Near_Jump)
  FFF7033F  CC14              mov.b   [r1], r4
  FFF70341  CC25              mov.b   [r2], r5
  FFF70343  4754              cmp     r5, r4
  FFF70345  20F2              beq.b   loc_FFF70337  ; XREF OUT: 0xFFF70337:loc_FFF70337
  FFF70347  FF0154            sub     r5, r4, r1
  FFF7034A  02                rts
loc_FFF7034B:
  ; XREF IN: 0xFFF70339(Code_Near_Jump)
  FFF7034B  6601              mov.l   #0, r1
  FFF7034D  02                rts
; --- Chunk 0xFFF70337..0xFFF7033F ---
loc_FFF70337:
  ; XREF IN: 0xFFF70345(Code_Near_Jump)
  FFF70337  6104              cmp     #0, r4
  FFF70339  2012              beq.b   loc_FFF7034B  ; XREF OUT: 0xFFF7034B:loc_FFF7034B
  FFF7033B  6211              add     #1, r1
  FFF7033D  6212              add     #1, r2
