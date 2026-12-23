; ============================================================================
; Function: sub_FFF5EB11
; Address:  0xFFF5EB11 - 0xFFF5EB1A (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF633B8 (sub_FFF63319) [Code_Near_Call]
; ============================================================================

sub_FFF5EB11:
  ; XREF IN: 0xFFF633B8(Code_Near_Call)
  FFF5EB11  FB5228140000      mov.l   #byte_1428, r5  ; XREF OUT: 0x00001428:byte_1428
  FFF5EB17  E351              mov.l   r1, [r5]
  FFF5EB19  02                rts
