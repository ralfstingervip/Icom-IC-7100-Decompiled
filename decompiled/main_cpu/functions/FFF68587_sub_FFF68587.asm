; ============================================================================
; Function: sub_FFF68587
; Address:  0xFFF68587 - 0xFFF68590 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF25A53 (sub_FFF25A4F) [Code_Near_Call]
; ============================================================================

sub_FFF68587:
  ; XREF IN: 0xFFF25A53(Code_Near_Call)
  FFF68587  FB42381C0100      mov.l   #byte_11C38, r4  ; XREF OUT: 0x00011C38:byte_11C38
  FFF6858D  5841              movu.b  [r4], r1
  FFF6858F  02                rts
