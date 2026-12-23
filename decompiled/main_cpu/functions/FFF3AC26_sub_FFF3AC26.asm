; ============================================================================
; Function: sub_FFF3AC26
; Address:  0xFFF3AC26 - 0xFFF3AC31 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C8B2 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF3AC26:
  ; XREF IN: 0xFFF1C8B2(Code_Near_Call)
  FFF3AC26  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3AC2C  F9443000          mov.b   #0, 30h[r4]
  FFF3AC30  02                rts
