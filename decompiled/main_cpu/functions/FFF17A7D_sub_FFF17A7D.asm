; ============================================================================
; Function: sub_FFF17A7D
; Address:  0xFFF17A7D - 0xFFF17A88 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C807 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF17A7D:
  ; XREF IN: 0xFFF1C807(Code_Near_Call)
  FFF17A7D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF17A83  F9443C01          mov.b   #1, 3Ch[r4]
  FFF17A87  02                rts
