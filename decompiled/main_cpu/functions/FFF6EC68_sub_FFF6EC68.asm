; ============================================================================
; Function: sub_FFF6EC68
; Address:  0xFFF6EC68 - 0xFFF6EC8C (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF636C8 (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF6E6D9 (sub_FFF6E59C) [Code_Near_Call]
; ============================================================================

sub_FFF6EC68:
  ; XREF IN: 0xFFF636C8(Code_Near_Call), 0xFFF6E6D9(Code_Near_Call)
  FFF6EC68  FB32803D0007      mov.l   #7003D80h, r3
  FFF6EC6E  FB42D0260000      mov.l   #byte_26D0, r4  ; XREF OUT: 0x000026D0:byte_26D0
  FFF6EC74  E034              mov.l   [r3], [r4]
  FFF6EC76  E5340101          mov.l   4[r3], 4[r4]
  FFF6EC7A  FB12D8260000      mov.l   #byte_26D8, r1  ; XREF OUT: 0x000026D8:byte_26D8
  FFF6EC80  FB22883D0007      mov.l   #7003D88h, r2
  FFF6EC86  754340            mov.l   #40h, r3 ; '@'
  FFF6EC89  7F8F              smovf
  FFF6EC8B  02                rts
