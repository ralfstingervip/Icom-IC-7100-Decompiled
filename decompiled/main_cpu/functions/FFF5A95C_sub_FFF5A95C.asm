; ============================================================================
; Function: sub_FFF5A95C
; Address:  0xFFF5A95C - 0xFFF5A965 (size=9 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4D3BE (sub_FFF4D3BE) [Code_Near_Jump]
;   <- 0xFFF4FD40 (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF583BA (sub_FFF583B3) [Code_Near_Call]
;   <- 0xFFF5A974 (sub_FFF5A96E) [Code_Near_Call]
; ============================================================================

sub_FFF5A95C:
  ; XREF IN: 0xFFF4D3BE(Code_Near_Jump), 0xFFF4FD40(Code_Near_Call), 0xFFF583BA(Code_Near_Call), 0xFFF5A974(Code_Near_Call)
  FFF5A95C  FB42A3FB0000      mov.l   #byte_FBA3, r4  ; XREF OUT: 0x0000FBA3:byte_FBA3
  FFF5A962  5841              movu.b  [r4], r1
  FFF5A964  02                rts
