; ============================================================================
; Function: sub_FFF409C9
; Address:  0xFFF409C9 - 0xFFF409E2 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4076B (sub_FFF40769) [Code_Near_Call]
; ============================================================================

sub_FFF409C9:
  ; XREF IN: 0xFFF4076B(Code_Near_Call)
  FFF409C9  5B11              movu.b  r1, r1
  FFF409CB  6604              mov.l   #0, r4
  FFF409CD  6101              cmp     #0, r1
  FFF409CF  210E              bne.b   loc_FFF409DD  ; XREF OUT: 0xFFF409DD:loc_FFF409DD
  FFF409D1  FB32340A0000      mov.l   #byte_A34, r3  ; XREF OUT: 0x00000A34:byte_A34
  FFF409D7  593555            movu.b  55h[r3], r5
  FFF409DA  6135              cmp     #3, r5
  FFF409DC  13                beq.s   loc_FFF409DF  ; XREF OUT: 0xFFF409DF:loc_FFF409DF
loc_FFF409DD:
  ; XREF IN: 0xFFF409CF(Code_Near_Jump)
  FFF409DD  6614              mov.l   #1, r4
loc_FFF409DF:
  ; XREF IN: 0xFFF409DC(Code_Near_Jump)
  FFF409DF  EF41              mov.l   r4, r1
  FFF409E1  02                rts
