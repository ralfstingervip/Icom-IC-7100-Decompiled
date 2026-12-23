; ============================================================================
; Function: sub_FFF6E44C
; Address:  0xFFF6E44C - 0xFFF6E45F (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BE8D (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF6E44C:
  ; XREF IN: 0xFFF1BE8D(Code_Near_Call)
  FFF6E44C  6605              mov.l   #0, r5
  FFF6E44E  FB427E260100      mov.l   #byte_1267E, r4  ; XREF OUT: 0x0001267E:byte_1267E
  FFF6E454  C345              mov.b   r5, [r4]
  FFF6E456  FB427F260100      mov.l   #byte_1267F, r4  ; XREF OUT: 0x0001267F:byte_1267F
  FFF6E45C  C345              mov.b   r5, [r4]
  FFF6E45E  02                rts
