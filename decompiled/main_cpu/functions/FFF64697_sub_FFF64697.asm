; ============================================================================
; Function: sub_FFF64697
; Address:  0xFFF64697 - 0xFFF646A8 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67FC9 (sub_FFF67B96) [Code_Near_Call]
; ============================================================================

sub_FFF64697:
  ; XREF IN: 0xFFF67FC9(Code_Near_Call)
  FFF64697  FB4234190000      mov.l   #byte_1934, r4  ; XREF OUT: 0x00001934:byte_1934
  FFF6469D  E041              mov.l   [r4], [r1]
  FFF6469F  FB423C190000      mov.l   #byte_193C, r4  ; XREF OUT: 0x0000193C:byte_193C
  FFF646A5  EC41              mov.l   [r4], r1
  FFF646A7  02                rts
