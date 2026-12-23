; ============================================================================
; Function: sub_FFF48752
; Address:  0xFFF48752 - 0xFFF4875B (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31645 (sub_FFF315A4) [Code_Near_Call]
; ============================================================================

sub_FFF48752:
  ; XREF IN: 0xFFF31645(Code_Near_Call)
  FFF48752  FB42100B0000      mov.l   #byte_B10, r4  ; XREF OUT: 0x00000B10:byte_B10
  FFF48758  A941              mov.l   10h[r4], r1
  FFF4875A  02                rts
