; ============================================================================
; Function: sub_FFF36512
; Address:  0xFFF36512 - 0xFFF3651D (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36353 (sub_FFF362FF) [Code_Near_Jump]
; ============================================================================

sub_FFF36512:
  ; XREF IN: 0xFFF36353(Code_Near_Jump)
  FFF36512  5B11              movu.b  r1, r1
  FFF36514  FB5294070000      mov.l   #byte_794, r5  ; XREF OUT: 0x00000794:byte_794
  FFF3651A  A0D9              mov.l   r1, 0Ch[r5]
  FFF3651C  02                rts
