; ============================================================================
; Function: sub_FFF3E4D4
; Address:  0xFFF3E4D4 - 0xFFF3E4DD (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3F6B7 (sub_FFF3F6B0) [Code_Near_Call]
;   <- 0xFFF3F6FD (sub_FFF3F6F6) [Code_Near_Call]
; ============================================================================

sub_FFF3E4D4:
  ; XREF IN: 0xFFF3F6B7(Code_Near_Call), 0xFFF3F6FD(Code_Near_Call)
  FFF3E4D4  FB421C0A0000      mov.l   #byte_A1C, r4  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E4DA  A949              mov.l   14h[r4], r1
  FFF3E4DC  02                rts
