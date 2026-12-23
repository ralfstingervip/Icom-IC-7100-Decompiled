; ============================================================================
; Function: sub_FFF55953
; Address:  0xFFF55953 - 0xFFF5595C (size=9 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF318DA (sub_FFF318D0) [Code_Near_Call]
;   <- 0xFFF348C8 (sub_FFF348C8) [Code_Near_Call]
;   <- 0xFFF348EF (sub_FFF348E3) [Code_Near_Call]
;   <- 0xFFF3492C (sub_FFF34916) [Code_Near_Call]
;   <- 0xFFF3B29D (sub_FFF3B27E) [Code_Near_Call]
;   <- 0xFFF3B30C (sub_FFF3B2CC) [Code_Near_Call]
;   <- 0xFFF3B351 (sub_FFF3B345) [Code_Near_Call]
; ============================================================================

sub_FFF55953:
  ; XREF IN: 0xFFF318DA(Code_Near_Call), 0xFFF348C8(Code_Near_Call), 0xFFF348EF(Code_Near_Call), 0xFFF3492C(Code_Near_Call), 0xFFF3B29D(Code_Near_Call), 0xFFF3B30C(Code_Near_Call), 0xFFF3B351(Code_Near_Call)
  FFF55953  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55959  5841              movu.b  [r4], r1
  FFF5595B  02                rts
