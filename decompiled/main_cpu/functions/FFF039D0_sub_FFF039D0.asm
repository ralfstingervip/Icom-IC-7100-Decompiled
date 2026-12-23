; ============================================================================
; Function: sub_FFF039D0
; Address:  0xFFF039D0 - 0xFFF039D9 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF03675 (sub_FFF03668) [Code_Near_Call]
;   <- 0xFFF039CA (sub_FFF039A5) [Code_Near_Jump]
; ============================================================================

sub_FFF039D0:
  ; XREF IN: 0xFFF03675(Code_Near_Call), 0xFFF039CA(Code_Near_Jump)
  FFF039D0  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF039D6  F84400            mov.b   #0, [r4]
