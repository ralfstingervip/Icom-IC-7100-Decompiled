; ============================================================================
; Function: sub_FFF58D65
; Address:  0xFFF58D65 - 0xFFF58D7D (size=24 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF3B46F (sub_FFF3B40E) [Code_Near_Call]
;   <- 0xFFF4BC85 (sub_FFF4BC48) [Code_Near_Call]
;   <- 0xFFF4D285 (sub_FFF4D283) [Code_Near_Call]
;   <- 0xFFF518F4 (sub_FFF518BD) [Code_Near_Call]
;   <- 0xFFF51B82 (sub_FFF51B28) [Code_Near_Call]
;   <- 0xFFF5717D (sub_FFF57144) [Code_Near_Call]
;   <- 0xFFF598BB (sub_FFF4D0E7) [Code_Near_Call]
;   <- 0xFFF5993C (sub_FFF4D0F5) [Code_Near_Call]
;   <- 0xFFF599CC (sub_FFF59960) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF58D65:
  ; XREF IN: 0xFFF3B46F(Code_Near_Call), 0xFFF4BC85(Code_Near_Call), 0xFFF4D285(Code_Near_Call), 0xFFF518F4(Code_Near_Call), 0xFFF51B82(Code_Near_Call), 0xFFF5717D(Code_Near_Call), 0xFFF598BB(Code_Near_Call), 0xFFF5993C(Code_Near_Call), ... (+1)
  FFF58D65  FB5299C70000      mov.l   #byte_C799, r5  ; XREF OUT: 0x0000C799:byte_C799
  FFF58D6B  5F11              movu.w  r1, r1
  FFF58D6D  FED152            movu.w  [r1, r5], r2
  FFF58D70  FB12F4630000      mov.l   #byte_63F4, r1  ; XREF OUT: 0x000063F4:byte_63F4
  FFF58D76  05131DFC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF58D7A  5B11              movu.b  r1, r1
  FFF58D7C  02                rts
