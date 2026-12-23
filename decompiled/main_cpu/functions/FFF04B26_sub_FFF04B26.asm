; ============================================================================
; Function: sub_FFF04B26
; Address:  0xFFF04B26 - 0xFFF04B2D (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF106BB (sub_FFF104E2) [Code_Near_Call]
; ============================================================================

sub_FFF04B26:
  ; XREF IN: 0xFFF106BB(Code_Near_Call)
  FFF04B26  FB12202C0000      mov.l   #byte_2C20, r1  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04B2C  02                rts
