; ============================================================================
; Function: sub_FFF70FAF
; Address:  0xFFF70FAF - 0xFFF70FBB (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF71AAE (sub_FFF71A8D) [Code_Near_Call]
; ============================================================================

sub_FFF70FAF:
  ; XREF IN: 0xFFF71AAE(Code_Near_Call)
  FFF70FAF  FB42B22B0100      mov.l   #byte_12BB2, r4  ; XREF OUT: 0x00012BB2:byte_12BB2
  FFF70FB5  5B11              movu.b  r1, r1
  FFF70FB7  FEC141            movu.b  [r1, r4], r1
  FFF70FBA  02                rts
