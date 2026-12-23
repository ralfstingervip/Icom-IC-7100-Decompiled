; ============================================================================
; Function: sub_FFF36E39
; Address:  0xFFF36E39 - 0xFFF36E42 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0B6ED (sub_FFF0B6D1) [Code_Near_Call]
; ============================================================================

sub_FFF36E39:
  ; XREF IN: 0xFFF0B6ED(Code_Near_Call)
  FFF36E39  FB42A4070000      mov.l   #byte_7A4, r4  ; XREF OUT: 0x000007A4:byte_7A4
  FFF36E3F  A849              mov.l   4[r4], r1
  FFF36E41  02                rts
