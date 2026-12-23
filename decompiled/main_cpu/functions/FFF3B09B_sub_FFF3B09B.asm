; ============================================================================
; Function: sub_FFF3B09B
; Address:  0xFFF3B09B - 0xFFF3B0A1 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF14568 (sub_FFF14568) [Code_Near_Jump]
; ============================================================================

sub_FFF3B09B:
  ; XREF IN: 0xFFF86220(Data_Offset)
  FFF3B09B  6611              mov.l   #1, r1
  FFF3B09D  04CB94FD          bra.a   sub_FFF14568  ; XREF OUT: 0xFFF14568:sub_FFF14568
