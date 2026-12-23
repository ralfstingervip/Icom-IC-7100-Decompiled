; ============================================================================
; Function: sub_FFF12284
; Address:  0xFFF12284 - 0xFFF1228B (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4FB8E (sub_FFF4FE07) [Code_Near_Call]
; ============================================================================

sub_FFF12284:
  ; XREF IN: 0xFFF4FB8E(Code_Near_Call)
  FFF12284  F8129C2C0000      mov.l   #byte_2C9C, [r1]  ; XREF OUT: 0x00002C9C:byte_2C9C
  FFF1228A  02                rts
