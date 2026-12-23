; ============================================================================
; Function: sub_FFF4D831
; Address:  0xFFF4D831 - 0xFFF4D838 (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4DAC9 (sub_FFF4DAC9) [Code_Near_Jump]
; ============================================================================

sub_FFF4D831:
  FFF4D831  6612              mov.l   #1, r2
  FFF4D833  EF21              mov.l   r2, r1
  FFF4D835  389402            bra.w   sub_FFF4DAC9  ; XREF OUT: 0xFFF4DAC9:sub_FFF4DAC9
