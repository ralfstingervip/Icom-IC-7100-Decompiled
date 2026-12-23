; ============================================================================
; Function: sub_FFF0C192
; Address:  0xFFF0C192 - 0xFFF0C19B (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0C19B (sub_FFF0C19B) [Code_Near_Call]
;   <- 0xFFF0CACD (sub_FFF0CAC9) [Code_Near_Call]
;   <- 0xFFF0D353 (sub_FFF0D353) [Code_Near_Call]
; ============================================================================

sub_FFF0C192:
  ; XREF IN: 0xFFF0C19B(Code_Near_Call), 0xFFF0CACD(Code_Near_Call), 0xFFF0D353(Code_Near_Call)
  FFF0C192  FB42A4020000      mov.l   #byte_2A4, r4  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0C198  A849              mov.l   4[r4], r1
  FFF0C19A  02                rts
