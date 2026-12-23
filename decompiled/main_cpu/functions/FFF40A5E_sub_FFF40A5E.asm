; ============================================================================
; Function: sub_FFF40A5E
; Address:  0xFFF40A5E - 0xFFF40A69 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF407DA (sub_FFF407DA) [Code_Near_Jump]
; ============================================================================

sub_FFF40A5E:
  ; XREF IN: 0xFFF407DA(Code_Near_Jump)
  FFF40A5E  FB52340A0000      mov.l   #byte_A34, r5  ; XREF OUT: 0x00000A34:byte_A34
  FFF40A64  F9545000          mov.b   #0, 50h[r5]
  FFF40A68  02                rts
