; ============================================================================
; Function: sub_FFF7CB76
; Address:  0xFFF7CB76 - 0xFFF7CB82 (size=12 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7C21E (sub_FFF7C218) [Code_Near_Call]
;   <- 0xFFF7C22F (sub_FFF7C225) [Code_Near_Call]
; ============================================================================

sub_FFF7CB76:
  ; XREF IN: 0xFFF7C21E(Code_Near_Call), 0xFFF7C22F(Code_Near_Call)
  FFF7CB76  4F32              mul     r3, r2
  FFF7CB78  4F14              mul     r1, r4
  FFF7CB7A  4B24              add     r2, r4
  FFF7CB7C  FC1F31            emulu   r3, r1
  FFF7CB7F  4B42              add     r4, r2
  FFF7CB81  02                rts
