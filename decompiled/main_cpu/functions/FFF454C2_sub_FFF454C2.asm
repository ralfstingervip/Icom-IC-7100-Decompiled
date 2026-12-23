; ============================================================================
; Function: sub_FFF454C2
; Address:  0xFFF454C2 - 0xFFF454CD (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43FD9 (sub_FFF43FC3) [Code_Near_Call]
; ============================================================================

sub_FFF454C2:
  ; XREF IN: 0xFFF43FD9(Code_Near_Call)
  FFF454C2  FB22F5DB0000      mov.l   #byte_DBF5, r2  ; XREF OUT: 0x0000DBF5:byte_DBF5
  FFF454C8  6683              mov.l   #8, r3
  FFF454CA  7F8F              smovf
  FFF454CC  02                rts
