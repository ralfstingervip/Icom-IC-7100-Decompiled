; ============================================================================
; Function: sub_FFF43846
; Address:  0xFFF43846 - 0xFFF4384F (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF34BE5 (sub_FFF34BE3) [Code_Near_Call]
;   <- 0xFFF34DF5 (sub_FFF34DB4) [Code_Near_Call]
; ============================================================================

sub_FFF43846:
  ; XREF IN: 0xFFF34BE5(Code_Near_Call), 0xFFF34DF5(Code_Near_Call)
  FFF43846  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF4384C  B149              movu.b  5[r4], r1
  FFF4384E  02                rts
