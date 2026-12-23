; ============================================================================
; Function: sub_FFF4A58D
; Address:  0xFFF4A58D - 0xFFF4A594 (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65F45 (sub_FFF65F18) [Code_Near_Call]
; ============================================================================

sub_FFF4A58D:
  ; XREF IN: 0xFFF65F45(Code_Near_Call)
  FFF4A58D  FB12AA0C0000      mov.l   #byte_CAA, r1  ; XREF OUT: 0x00000CAA:byte_CAA
  FFF4A593  02                rts
