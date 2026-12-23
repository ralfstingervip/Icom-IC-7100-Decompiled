; ============================================================================
; Function: sub_FFF04A0A
; Address:  0xFFF04A0A - 0xFFF04A13 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD9B (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF04A0A:
  ; XREF IN: 0xFFF1BD9B(Code_Near_Call)
  FFF04A0A  FB52FA880000      mov.l   #byte_88FA, r5  ; XREF OUT: 0x000088FA:byte_88FA
  FFF04A10  C351              mov.b   r1, [r5]
  FFF04A12  02                rts
