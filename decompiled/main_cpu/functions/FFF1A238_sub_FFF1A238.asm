; ============================================================================
; Function: sub_FFF1A238
; Address:  0xFFF1A238 - 0xFFF1A272 (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1A42C (sub_FFF1A42C) [Code_Near_Call]
; ============================================================================

sub_FFF1A238:
  ; XREF IN: 0xFFF1A42C(Code_Near_Call)
  FFF1A238  FB126E2D0000      mov.l   #byte_2D6E, r1  ; XREF OUT: 0x00002D6E:byte_2D6E
  FFF1A23E  754335            mov.l   #35h, r3 ; '5'
  FFF1A241  6602              mov.l   #0, r2
  FFF1A243  7F88              sstr.b
  FFF1A245  6602              mov.l   #0, r2
  FFF1A247  FB526E2D0000      mov.l   #byte_2D6E, r5  ; XREF OUT: 0x00002D6E:byte_2D6E
  FFF1A24D  C75235            mov.b   r2, 35h[r5]
  FFF1A250  FB12A42D0000      mov.l   #byte_2DA4, r1  ; XREF OUT: 0x00002DA4:byte_2DA4
  FFF1A256  75436A            mov.l   #6Ah, r3 ; 'j'
  FFF1A259  7F88              sstr.b
  FFF1A25B  6602              mov.l   #0, r2
  FFF1A25D  FB526E2D0000      mov.l   #byte_2D6E, r5  ; XREF OUT: 0x00002D6E:byte_2D6E
  FFF1A263  C752A0            mov.b   r2, 0A0h[r5]
  FFF1A266  FB124FAA0000      mov.l   #byte_AA4F, r1  ; XREF OUT: 0x0000AA4F:byte_AA4F
  FFF1A26C  754335            mov.l   #35h, r3 ; '5'
  FFF1A26F  7F88              sstr.b
  FFF1A271  02                rts
