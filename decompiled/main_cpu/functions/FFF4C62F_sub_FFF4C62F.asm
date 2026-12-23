; ============================================================================
; Function: sub_FFF4C62F
; Address:  0xFFF4C62F - 0xFFF4C645 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BBBE (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF4C62F:
  ; XREF IN: 0xFFF1BBBE(Code_Near_Call)
  FFF4C62F  6605              mov.l   #0, r5
  FFF4C631  FB42B83A0000      mov.l   #byte_3AB8, r4  ; XREF OUT: 0x00003AB8:byte_3AB8
  FFF4C637  C345              mov.b   r5, [r4]
  FFF4C639  C74569            mov.b   r5, 69h[r4]
  FFF4C63C  C7456A            mov.b   r5, 6Ah[r4]
  FFF4C63F  A6CD              mov.l   r5, 6Ch[r4]
  FFF4C641  C74570            mov.b   r5, 70h[r4]
  FFF4C644  02                rts
