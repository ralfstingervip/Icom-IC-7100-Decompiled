; ============================================================================
; Function: sub_FFF29996
; Address:  0xFFF29996 - 0xFFF299C5 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF299D9 (sub_FFF299C5) [Code_Near_Call]
; ============================================================================

sub_FFF29996:
  ; XREF IN: 0xFFF299D9(Code_Near_Call)
  FFF29996  FB2278AF0000      mov.l   #byte_AF78, r2  ; XREF OUT: 0x0000AF78:byte_AF78
  FFF2999C  5824              movu.b  [r2], r4
  FFF2999E  FB52E450F8FF      mov.l   #byte_FFF850E4, r5; BE32 data -> 0xFFF84B1C  ; XREF OUT: 0xFFF850E4:byte_FFF850E4
  FFF299A4  EF13              mov.l   r1, r3
  FFF299A6  FE6451            mov.l   [r4, r5], r1
  FFF299A9  2E14              bra.b   loc_FFF299BD  ; XREF OUT: 0xFFF299BD:loc_FFF299BD
loc_FFF299AB:
  ; XREF IN: 0xFFF299C2(Code_Near_Jump)
  FFF299AB  EC15              mov.l   [r1], r5
  FFF299AD  4753              cmp     r5, r3
  FFF299AF  2308              bltu.b  loc_FFF299B7  ; XREF OUT: 0xFFF299B7:loc_FFF299B7
  FFF299B1  06851301          cmp     4[r1].l, r3
  FFF299B5  250F              bleu.b  loc_FFF299C4  ; XREF OUT: 0xFFF299C4:loc_FFF299C4
loc_FFF299B7:
  ; XREF IN: 0xFFF299AF(Code_Near_Jump)
  FFF299B7  4735              cmp     r3, r5
  FFF299B9  220B              bgeu.b  loc_FFF299C4  ; XREF OUT: 0xFFF299C4:loc_FFF299C4
  FFF299BB  6281              add     #8, r1
loc_FFF299BD:
  ; XREF IN: 0xFFF299A9(Code_Near_Jump)
  FFF299BD  5815              movu.b  [r1], r5
  FFF299BF  7555FF            cmp     #-1, r5
  FFF299C2  21E9              bne.b   loc_FFF299AB  ; XREF OUT: 0xFFF299AB:loc_FFF299AB
loc_FFF299C4:
  ; XREF IN: 0xFFF299B5(Code_Near_Jump), 0xFFF299B9(Code_Near_Jump)
  FFF299C4  02                rts
