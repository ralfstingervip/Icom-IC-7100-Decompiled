; ============================================================================
; Function: sub_FFF3925D
; Address:  0xFFF3925D - 0xFFF39264 (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF14302 (sub_FFF14302) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF3925D:
  ; XREF IN: 0xFFF39285(Data_Offset)
  FFF3925D  05A5B0FD          bsr.a   sub_FFF14302  ; XREF OUT: 0xFFF14302:sub_FFF14302
  FFF39261  387DE1            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
