; ============================================================================
; Function: sub_FFF5509B
; Address:  0xFFF5509B - 0xFFF550AD (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BC63 (sub_FFF2B8AD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF55C27 (sub_FFF55C27) [Code_Near_Call]
;   -> 0xFFF55C5C (sub_FFF55C5C) [Code_Near_Call]
;   -> 0xFFF55069 (sub_FFF55069) [Code_Near_Jump]
; ============================================================================

sub_FFF5509B:
  ; XREF IN: 0xFFF2BC63(Code_Near_Call)
  FFF5509B  5B11              movu.b  r1, r1
  FFF5509D  398A0B            bsr.w   sub_FFF55C27  ; XREF OUT: 0xFFF55C27:sub_FFF55C27
  FFF550A0  EF12              mov.l   r1, r2
  FFF550A2  FB127CF20000      mov.l   #byte_F27C, r1  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF550A8  39B40B            bsr.w   sub_FFF55C5C  ; XREF OUT: 0xFFF55C5C:sub_FFF55C5C
  FFF550AB  2EBE              bra.b   sub_FFF55069  ; XREF OUT: 0xFFF55069:sub_FFF55069
