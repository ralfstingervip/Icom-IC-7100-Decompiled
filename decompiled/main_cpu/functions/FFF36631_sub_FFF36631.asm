; ============================================================================
; Function: sub_FFF36631
; Address:  0xFFF36631 - 0xFFF36652 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3F286 (sub_FFF3F253) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF04C68 (sub_FFF04C68) [Code_Near_Call]
; ============================================================================

sub_FFF36631:
  ; XREF IN: 0xFFF3F286(Code_Near_Jump)
  FFF36631  7EA6              push.l  r6
  FFF36633  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF36639  5851              movu.b  [r5], r1
  FFF3663B  FB62A0C10000      mov.l   #byte_C1A0, r6  ; XREF OUT: 0x0000C1A0:byte_C1A0
  FFF36641  0527E6FC          bsr.a   sub_FFF04C68  ; XREF OUT: 0xFFF04C68:sub_FFF04C68
  FFF36645  4B16              add     r1, r6
  FFF36647  FB5200D60000      mov.l   #byte_D600, r5  ; XREF OUT: 0x0000D600:byte_D600
  FFF3664D  C065              mov.b   [r6], [r5]
  FFF3664F  3F6601            rtsd    #4, r6-r6
