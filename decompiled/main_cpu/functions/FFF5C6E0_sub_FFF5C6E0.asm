; ============================================================================
; Function: sub_FFF5C6E0
; Address:  0xFFF5C6E0 - 0xFFF5C70C (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF58B7B (sub_FFF58AF2) [Code_Near_Call]
; ============================================================================

sub_FFF5C6E0:
  ; XREF IN: 0xFFF58B7B(Code_Near_Call)
  FFF5C6E0  FB122CFF0000      mov.l   #byte_FF2C, r1  ; XREF OUT: 0x0000FF2C:byte_FF2C
  FFF5C6E6  FB3A8C0A          mov.l   #0A8Ch, r3
  FFF5C6EA  7542FF            mov.l   #-1, r2
  FFF5C6ED  7F88              sstr.b
  FFF5C6EF  FB12B8090100      mov.l   #byte_109B8, r1  ; XREF OUT: 0x000109B8:byte_109B8
  FFF5C6F5  FB3A8C0A          mov.l   #0A8Ch, r3
  FFF5C6F9  7542FF            mov.l   #-1, r2
  FFF5C6FC  7F88              sstr.b
  FFF5C6FE  FB1244140100      mov.l   #byte_11444, r1  ; XREF OUT: 0x00011444:byte_11444
  FFF5C704  7543E1            mov.l   #-1Fh, r3
  FFF5C707  6602              mov.l   #0, r2
  FFF5C709  7F88              sstr.b
  FFF5C70B  02                rts
