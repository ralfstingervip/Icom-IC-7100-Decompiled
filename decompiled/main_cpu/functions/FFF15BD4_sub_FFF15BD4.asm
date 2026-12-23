; ============================================================================
; Function: sub_FFF15BD4
; Address:  0xFFF15BD4 - 0xFFF15BE8 (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF15BEC (sub_FFF15BE8) [Code_Near_Call]
;   <- 0xFFF24012 (sub_FFF24012) [Code_Near_Call]
; ============================================================================

sub_FFF15BD4:
  ; XREF IN: 0xFFF15BEC(Code_Near_Call), 0xFFF24012(Code_Near_Call)
  FFF15BD4  FB42FBAA0000      mov.l   #byte_AAFB, r4  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF15BDA  5844              movu.b  [r4], r4
  FFF15BDC  FB521FA80000      mov.l   #byte_A81F, r5  ; XREF OUT: 0x0000A81F:byte_A81F
  FFF15BE2  6334              mul     #3, r4
  FFF15BE4  FEC451            movu.b  [r4, r5], r1
  FFF15BE7  02                rts
