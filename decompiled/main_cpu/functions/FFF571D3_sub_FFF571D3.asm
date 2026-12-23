; ============================================================================
; Function: sub_FFF571D3
; Address:  0xFFF571D3 - 0xFFF571DE (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D0D3 (sub_FFF4D0D3) [Code_Near_Jump]
; ============================================================================

sub_FFF571D3:
  ; XREF IN: 0xFFF4D0D3(Code_Near_Jump)
  FFF571D3  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF571D9  A8CD              mov.l   0Ch[r4], r5
  FFF571DB  B151              movu.b  4[r5], r1
  FFF571DD  02                rts
