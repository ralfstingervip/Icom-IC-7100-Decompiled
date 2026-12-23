; ============================================================================
; Function: sub_FFF43A3F
; Address:  0xFFF43A3F - 0xFFF43A56 (size=23 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF36063 (sub_FFF36059) [Code_Near_Call]
;   <- 0xFFF36083 (sub_FFF36083) [Code_Near_Call]
;   <- 0xFFF360E2 (sub_FFF360BE) [Code_Near_Call]
; ============================================================================

sub_FFF43A3F:
  ; XREF IN: 0xFFF36063(Code_Near_Call), 0xFFF36083(Code_Near_Call), 0xFFF360E2(Code_Near_Call)
  FFF43A3F  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43A45  B0C5              movu.b  2[r4], r5
  FFF43A47  75411B            mov.l   #1Bh, r1
  FFF43A4A  6105              cmp     #0, r5
  FFF43A4C  19                bne.s   loc_FFF43A55  ; XREF OUT: 0xFFF43A55:loc_FFF43A55
  FFF43A4D  FB42E7D50000      mov.l   #byte_D5E7, r4  ; XREF OUT: 0x0000D5E7:byte_D5E7
  FFF43A53  5841              movu.b  [r4], r1
loc_FFF43A55:
  ; XREF IN: 0xFFF43A4C(Code_Near_Jump)
  FFF43A55  02                rts
