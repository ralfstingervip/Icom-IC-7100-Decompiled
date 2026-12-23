; ============================================================================
; Function: sub_FFF454AC
; Address:  0xFFF454AC - 0xFFF454B7 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43FCB (sub_FFF43FC3) [Code_Near_Call]
; ============================================================================

sub_FFF454AC:
  ; XREF IN: 0xFFF43FCB(Code_Near_Call)
  FFF454AC  FB22E5DB0000      mov.l   #byte_DBE5, r2  ; XREF OUT: 0x0000DBE5:byte_DBE5
  FFF454B2  6683              mov.l   #8, r3
  FFF454B4  7F8F              smovf
  FFF454B6  02                rts
