; ============================================================================
; Function: sub_FFF559B2
; Address:  0xFFF559B2 - 0xFFF559C6 (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF34920 (sub_FFF34916) [Code_Near_Call]
;   <- 0xFFF55897 (sub_FFF55871) [Code_Near_Jump]
; ============================================================================

sub_FFF559B2:
  ; XREF IN: 0xFFF34920(Code_Near_Call), 0xFFF55897(Code_Near_Jump)
  FFF559B2  FB527CF20000      mov.l   #byte_F27C, r5  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF559B8  5B11              movu.b  r1, r1
  FFF559BA  FEC154            movu.b  [r1, r5], r4
  FFF559BD  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF559C3  80D4              mov.b   r4, 2[r5]
  FFF559C5  02                rts
