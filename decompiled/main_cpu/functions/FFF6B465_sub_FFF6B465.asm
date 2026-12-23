; ============================================================================
; Function: sub_FFF6B465
; Address:  0xFFF6B465 - 0xFFF6B46F (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6B1EE (sub_FFF6B1BC) [Code_Near_Jump]
;   <- 0xFFF6B301 (sub_FFF6B22F) [Code_Near_Call]
; ============================================================================

sub_FFF6B465:
  ; XREF IN: 0xFFF6B1EE(Code_Near_Jump), 0xFFF6B301(Code_Near_Call)
  FFF6B465  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B46B  F8442F            mov.b   #2Fh, [r4] ; '/'
  FFF6B46E  02                rts
