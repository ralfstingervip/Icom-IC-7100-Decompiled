; ============================================================================
; Function: sub_FFF46306
; Address:  0xFFF46306 - 0xFFF46310 (size=10 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF46128 (sub_FFF46128) [Code_Near_Call]
;   <- 0xFFF4617C (sub_FFF46159) [Code_Near_Call]
;   <- 0xFFF46391 (sub_FFF46310) [Code_Near_Jump]
;   <- 0xFFF5017C (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50209 (sub_FFF50063) [Code_Near_Call]
; ============================================================================

sub_FFF46306:
  ; XREF IN: 0xFFF46128(Code_Near_Call), 0xFFF4617C(Code_Near_Call), 0xFFF46391(Code_Near_Jump), 0xFFF5017C(Code_Near_Call), 0xFFF50209(Code_Near_Call)
  FFF46306  FB42D0E70000      mov.l   #byte_E7D0, r4  ; XREF OUT: 0x0000E7D0:byte_E7D0
  FFF4630C  C44401            mov.b   [r4], 1[r4]
  FFF4630F  02                rts
