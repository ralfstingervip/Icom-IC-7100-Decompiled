; ============================================================================
; Function: sub_FFF6D8F9
; Address:  0xFFF6D8F9 - 0xFFF6D91D (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF636BF (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF6D36A (sub_FFF6D22D) [Code_Near_Call]
; ============================================================================

sub_FFF6D8F9:
  ; XREF IN: 0xFFF636BF(Code_Near_Call), 0xFFF6D36A(Code_Near_Call)
  FFF6D8F9  FB32383D0007      mov.l   #7003D38h, r3
  FFF6D8FF  FB4298250000      mov.l   #byte_2598, r4  ; XREF OUT: 0x00002598:byte_2598
  FFF6D905  E034              mov.l   [r3], [r4]
  FFF6D907  E5340101          mov.l   4[r3], 4[r4]
  FFF6D90B  FB12A0250000      mov.l   #byte_25A0, r1  ; XREF OUT: 0x000025A0:byte_25A0
  FFF6D911  FB22403D0007      mov.l   #7003D40h, r2
  FFF6D917  754340            mov.l   #40h, r3 ; '@'
  FFF6D91A  7F8F              smovf
  FFF6D91C  02                rts
