; ============================================================================
; Function: sub_FFF55965
; Address:  0xFFF55965 - 0xFFF55979 (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF348EB (sub_FFF348E3) [Code_Near_Call]
;   <- 0xFFF5588A (sub_FFF55871) [Code_Near_Jump]
; ============================================================================

sub_FFF55965:
  ; XREF IN: 0xFFF348EB(Code_Near_Call), 0xFFF5588A(Code_Near_Jump)
  FFF55965  FB527CF20000      mov.l   #byte_F27C, r5  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF5596B  5B11              movu.b  r1, r1
  FFF5596D  FEC154            movu.b  [r1, r5], r4
  FFF55970  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55976  805C              mov.b   r4, 1[r5]
  FFF55978  02                rts
