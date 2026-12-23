; ============================================================================
; Function: sub_FFF0E44E
; Address:  0xFFF0E44E - 0xFFF0E45D (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A289 (sub_FFF6A226) [Code_Near_Call]
; ============================================================================

sub_FFF0E44E:
  ; XREF IN: 0xFFF6A289(Code_Near_Call)
  FFF0E44E  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0E454  F55212            btst    #2, 12h[r5].b
  FFF0E457  FCDB52            scgeu.l r5
  FFF0E45A  EF51              mov.l   r5, r1
  FFF0E45C  02                rts
