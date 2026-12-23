; ============================================================================
; Function: sub_FFF5069E
; Address:  0xFFF5069E - 0xFFF506A8 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF505FD (sub_FFF505CB) [Code_Near_Call]
;   <- 0xFFF50617 (sub_FFF505CB) [Code_Near_Jump]
; ============================================================================

sub_FFF5069E:
  ; XREF IN: 0xFFF505FD(Code_Near_Call), 0xFFF50617(Code_Near_Jump)
  FFF5069E  FB42C9E90000      mov.l   #byte_E9C9, r4  ; XREF OUT: 0x0000E9C9:byte_E9C9
  FFF506A4  F84496            mov.b   #-6Ah, [r4]
  FFF506A7  02                rts
