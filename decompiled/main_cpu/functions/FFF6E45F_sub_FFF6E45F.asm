; ============================================================================
; Function: sub_FFF6E45F
; Address:  0xFFF6E45F - 0xFFF6E472 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64B3B (sub_FFF64B25) [Code_Near_Call]
; ============================================================================

sub_FFF6E45F:
  ; XREF IN: 0xFFF64B3B(Code_Near_Call)
  FFF6E45F  FB427E260100      mov.l   #byte_1267E, r4  ; XREF OUT: 0x0001267E:byte_1267E
  FFF6E465  FB327F260100      mov.l   #byte_1267F, r3  ; XREF OUT: 0x0001267F:byte_1267F
  FFF6E46B  5841              movu.b  [r4], r1
  FFF6E46D  5834              movu.b  [r3], r4
  FFF6E46F  5741              or      r4, r1
  FFF6E471  02                rts
