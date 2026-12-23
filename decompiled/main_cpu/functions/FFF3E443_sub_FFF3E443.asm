; ============================================================================
; Function: sub_FFF3E443
; Address:  0xFFF3E443 - 0xFFF3E44D (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3CC00 (sub_FFF3CC00) [Code_Near_Jump]
; ============================================================================

sub_FFF3E443:
  ; XREF IN: 0xFFF3CC00(Code_Near_Jump)
  FFF3E443  FB52F8090000      mov.l   #byte_9F8, r5  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E449  F15618            bset    #6, 18h[r5].b
  FFF3E44C  02                rts
