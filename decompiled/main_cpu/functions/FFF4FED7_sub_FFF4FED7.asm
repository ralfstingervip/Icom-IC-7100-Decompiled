; ============================================================================
; Function: sub_FFF4FED7
; Address:  0xFFF4FED7 - 0xFFF4FEE1 (size=10 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF09978 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0998A (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF3B043 (sub_FFF3B037) [Code_Near_Jump]
;   <- 0xFFF3C069 (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF3C1A6 (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF5035C (sub_FFF50320) [Code_Near_Call]
; ============================================================================

sub_FFF4FED7:
  ; XREF IN: 0xFFF09978(Code_Near_Call), 0xFFF0998A(Code_Near_Call), 0xFFF3B043(Code_Near_Jump), 0xFFF3C069(Code_Near_Call), 0xFFF3C1A6(Code_Near_Call), 0xFFF5035C(Code_Near_Call)
  FFF4FED7  FB422CE90000      mov.l   #byte_E92C, r4  ; XREF OUT: 0x0000E92C:byte_E92C
  FFF4FEDD  F84400            mov.b   #0, [r4]
  FFF4FEE0  02                rts
