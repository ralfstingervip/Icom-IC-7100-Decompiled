; ============================================================================
; Function: sub_FFF43A28
; Address:  0xFFF43A28 - 0xFFF43A3F (size=23 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF12D98 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF35550 (sub_FFF35534) [Code_Near_Call]
;   <- 0xFFF36116 (sub_FFF36100) [Code_Near_Call]
;   <- 0xFFF3615D (sub_FFF35D6D) [Code_Near_Call]
;   <- 0xFFF41EDC (sub_FFF4184B) [Code_Near_Call]
; ============================================================================

sub_FFF43A28:
  ; XREF IN: 0xFFF12D98(Code_Near_Call), 0xFFF35550(Code_Near_Call), 0xFFF36116(Code_Near_Call), 0xFFF3615D(Code_Near_Call), 0xFFF41EDC(Code_Near_Call)
  FFF43A28  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43A2E  B0C5              movu.b  2[r4], r5
  FFF43A30  75411B            mov.l   #1Bh, r1
  FFF43A33  6105              cmp     #0, r5
  FFF43A35  19                bne.s   loc_FFF43A3E  ; XREF OUT: 0xFFF43A3E:loc_FFF43A3E
  FFF43A36  FB42E9D50000      mov.l   #byte_D5E9, r4  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF43A3C  5841              movu.b  [r4], r1
loc_FFF43A3E:
  ; XREF IN: 0xFFF43A35(Code_Near_Jump)
  FFF43A3E  02                rts
