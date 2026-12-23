; ============================================================================
; Function: sub_FFF454CD
; Address:  0xFFF454CD - 0xFFF454D8 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43FDF (sub_FFF43FC3) [Code_Near_Call]
; ============================================================================

sub_FFF454CD:
  ; XREF IN: 0xFFF43FDF(Code_Near_Call)
  FFF454CD  FB22FDDB0000      mov.l   #byte_DBFD, r2  ; XREF OUT: 0x0000DBFD:byte_DBFD
  FFF454D3  66C3              mov.l   #0Ch, r3
  FFF454D5  7F8F              smovf
  FFF454D7  02                rts
