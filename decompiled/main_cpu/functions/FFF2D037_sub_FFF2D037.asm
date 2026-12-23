; ============================================================================
; Function: sub_FFF2D037
; Address:  0xFFF2D037 - 0xFFF2D041 (size=10 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF2D104 (sub_FFF2D0AE) [Code_Near_Call]
;   <- 0xFFF2D133 (sub_FFF2D10F) [Code_Near_Call]
;   <- 0xFFF2D20C (sub_FFF2D1AC) [Code_Near_Call]
;   <- 0xFFF2D42F (sub_FFF2D3E7) [Code_Near_Call]
;   <- 0xFFF2D49D (sub_FFF2D46A) [Code_Near_Call]
;   <- 0xFFF2D6B9 (sub_FFF2D68E) [Code_Near_Call]
;   <- 0xFFF2D789 (sub_FFF2D758) [Code_Near_Call]
;   <- 0xFFF2D834 (sub_FFF2D841) [Code_Near_Call]
;   <- 0xFFF2D91C (sub_FFF2D8EB) [Code_Near_Call]
;   <- 0xFFF2DA9B (sub_FFF2DA5A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2D01A (sub_FFF2D01A) [Code_Near_Jump]
; ============================================================================

sub_FFF2D037:
  ; XREF IN: 0xFFF2D104(Code_Near_Call), 0xFFF2D133(Code_Near_Call), 0xFFF2D20C(Code_Near_Call), 0xFFF2D42F(Code_Near_Call), 0xFFF2D49D(Code_Near_Call), 0xFFF2D6B9(Code_Near_Call), 0xFFF2D789(Code_Near_Call), 0xFFF2D834(Code_Near_Call), ... (+2)
  FFF2D037  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D03D  5851              movu.b  [r5], r1
  FFF2D03F  2EDB              bra.b   sub_FFF2D01A  ; XREF OUT: 0xFFF2D01A:sub_FFF2D01A
