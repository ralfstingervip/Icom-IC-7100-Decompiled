; ============================================================================
; Function: sub_FFF4875B
; Address:  0xFFF4875B - 0xFFF48764 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2C76D (sub_FFF2C74E) [Code_Near_Call]
;   <- 0xFFF54E30 (sub_FFF54E2B) [Code_Near_Jump]
; ============================================================================

sub_FFF4875B:
  ; XREF IN: 0xFFF2C76D(Code_Near_Call), 0xFFF54E30(Code_Near_Jump)
  FFF4875B  FB42100B0000      mov.l   #byte_B10, r4  ; XREF OUT: 0x00000B10:byte_B10
  FFF48761  A949              mov.l   14h[r4], r1
  FFF48763  02                rts
