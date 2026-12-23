; ============================================================================
; Function: sub_FFF35094
; Address:  0xFFF35094 - 0xFFF3509F (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6ECB6 (sub_FFF6EC8C) [Code_Near_Call]
; ============================================================================

sub_FFF35094:
  ; XREF IN: 0xFFF6ECB6(Code_Near_Call)
  FFF35094  FB42C4B10000      mov.l   #byte_B1C4, r4  ; XREF OUT: 0x0000B1C4:byte_B1C4
  FFF3509A  F84A0002          mov.l   #200h, [r4]
  FFF3509E  02                rts
