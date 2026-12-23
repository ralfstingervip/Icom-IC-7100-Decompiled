; ============================================================================
; Function: sub_FFF43A56
; Address:  0xFFF43A56 - 0xFFF43A6F (size=25 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF128BD (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF1871B (sub_FFF1871B) [Code_Near_Call]
;   <- 0xFFF18885 (sub_FFF18866) [Code_Near_Call]
;   <- 0xFFF18DD2 (sub_FFF18D60) [Code_Near_Call]
;   <- 0xFFF34C81 (sub_FFF34C79) [Code_Near_Call]
;   <- 0xFFF34CA3 (sub_FFF34CA3) [Code_Near_Call]
;   <- 0xFFF34D06 (sub_FFF34D00) [Code_Near_Call]
;   <- 0xFFF34ED3 (sub_FFF34ED3) [Code_Near_Call]
;   <- 0xFFF35536 (sub_FFF35534) [Code_Near_Call]
; ============================================================================

sub_FFF43A56:
  ; XREF IN: 0xFFF128BD(Code_Near_Call), 0xFFF1871B(Code_Near_Call), 0xFFF18885(Code_Near_Call), 0xFFF18DD2(Code_Near_Call), 0xFFF34C81(Code_Near_Call), 0xFFF34CA3(Code_Near_Call), 0xFFF34D06(Code_Near_Call), 0xFFF34ED3(Code_Near_Call), ... (+1)
  FFF43A56  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43A5C  B0C5              movu.b  2[r4], r5
  FFF43A5E  6671              mov.l   #7, r1
  FFF43A60  6105              cmp     #0, r5
  FFF43A62  210C              bne.b   loc_FFF43A6E  ; XREF OUT: 0xFFF43A6E:loc_FFF43A6E
  FFF43A64  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF43A6A  B241              movu.b  8[r4], r1
  FFF43A6C  64F1              and     #0Fh, r1
loc_FFF43A6E:
  ; XREF IN: 0xFFF43A62(Code_Near_Jump)
  FFF43A6E  02                rts
