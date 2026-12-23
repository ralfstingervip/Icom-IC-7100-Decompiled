; ============================================================================
; Function: sub_FFF45519
; Address:  0xFFF45519 - 0xFFF45522 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44974 (sub_FFF4490E) [Code_Near_Call]
; ============================================================================

sub_FFF45519:
  ; XREF IN: 0xFFF44974(Code_Near_Call)
  FFF45519  FB520CDC0000      mov.l   #byte_DC0C, r5  ; XREF OUT: 0x0000DC0C:byte_DC0C
  FFF4551F  C351              mov.b   r1, [r5]
  FFF45521  02                rts
