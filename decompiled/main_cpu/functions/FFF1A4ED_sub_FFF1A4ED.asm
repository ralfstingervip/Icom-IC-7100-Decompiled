; ============================================================================
; Function: sub_FFF1A4ED
; Address:  0xFFF1A4ED - 0xFFF1A4F6 (size=9 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1A346 (sub_FFF1A328) [Code_Near_Call]
;   <- 0xFFF1A3CF (sub_FFF1A3B6) [Code_Near_Call]
;   <- 0xFFF1A46F (sub_FFF1A450) [Code_Near_Call]
;   <- 0xFFF1A4FA (sub_FFF1A4F6) [Code_Near_Call]
; ============================================================================

sub_FFF1A4ED:
  ; XREF IN: 0xFFF1A346(Code_Near_Call), 0xFFF1A3CF(Code_Near_Call), 0xFFF1A46F(Code_Near_Call), 0xFFF1A4FA(Code_Near_Call)
  FFF1A4ED  FB42102E0000      mov.l   #byte_2E10, r4  ; XREF OUT: 0x00002E10:byte_2E10
  FFF1A4F3  5841              movu.b  [r4], r1
  FFF1A4F5  02                rts
