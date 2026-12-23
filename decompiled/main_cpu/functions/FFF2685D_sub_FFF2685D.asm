; ============================================================================
; Function: sub_FFF2685D
; Address:  0xFFF2685D - 0xFFF26866 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26841 (sub_FFF26811) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF27959 (sub_FFF27959) [Code_Near_Jump]
; ============================================================================

sub_FFF2685D:
  ; XREF IN: 0xFFF26841(Code_Near_Call)
  FFF2685D  FB1265B50000      mov.l   #byte_B565, r1  ; XREF OUT: 0x0000B565:byte_B565
  FFF26863  38F610            bra.w   sub_FFF27959  ; XREF OUT: 0xFFF27959:sub_FFF27959
