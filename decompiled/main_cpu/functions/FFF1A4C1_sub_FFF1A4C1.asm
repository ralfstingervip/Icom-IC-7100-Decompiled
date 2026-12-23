; ============================================================================
; Function: sub_FFF1A4C1
; Address:  0xFFF1A4C1 - 0xFFF1A4ED (size=44 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF1A225 (sub_FFF1A1FC) [Code_Near_Call]
;   <- 0xFFF1A383 (sub_FFF1A328) [Code_Near_Call]
;   <- 0xFFF1A3E6 (sub_FFF1A3B6) [Code_Near_Call]
;   <- 0xFFF1A485 (sub_FFF1A450) [Code_Near_Call]
;   <- 0xFFF1A52A (sub_FFF1A4F6) [Code_Near_Call]
;   <- 0xFFF39713 (sub_FFF18866) [Code_Near_Call]
;   <- 0xFFF3986A (sub_FFF39841) [Code_Near_Call]
; ============================================================================

sub_FFF1A4C1:
  ; XREF IN: 0xFFF1A225(Code_Near_Call), 0xFFF1A383(Code_Near_Call), 0xFFF1A3E6(Code_Near_Call), 0xFFF1A485(Code_Near_Call), 0xFFF1A52A(Code_Near_Call), 0xFFF39713(Code_Near_Call), 0xFFF3986A(Code_Near_Call)
  FFF1A4C1  5B11              movu.b  r1, r1
  FFF1A4C3  6101              cmp     #0, r1
  FFF1A4C5  2110              bne.b   loc_FFF1A4D5  ; XREF OUT: 0xFFF1A4D5:loc_FFF1A4D5
  FFF1A4C7  FB42102E0000      mov.l   #byte_2E10, r4  ; XREF OUT: 0x00002E10:byte_2E10
  FFF1A4CD  FA44040200        mov.b   #0, 204h[r4]
  FFF1A4D2  6611              mov.l   #1, r1
  FFF1A4D4  0D                bra.s   loc_FFF1A4D9  ; XREF OUT: 0xFFF1A4D9:loc_FFF1A4D9
loc_FFF1A4D5:
  ; XREF IN: 0xFFF1A4C5(Code_Near_Jump)
  FFF1A4D5  6111              cmp     #1, r1
  FFF1A4D7  210D              bne.b   loc_FFF1A4E4  ; XREF OUT: 0xFFF1A4E4:loc_FFF1A4E4
loc_FFF1A4D9:
  ; XREF IN: 0xFFF1A4D4(Code_Near_Jump)
  FFF1A4D9  FB42102E0000      mov.l   #byte_2E10, r4  ; XREF OUT: 0x00002E10:byte_2E10
  FFF1A4DF  FA45010100        mov.w   #0, 202h[r4]
loc_FFF1A4E4:
  ; XREF IN: 0xFFF1A4D7(Code_Near_Jump)
  FFF1A4E4  FB42102E0000      mov.l   #byte_2E10, r4  ; XREF OUT: 0x00002E10:byte_2E10
  FFF1A4EA  C341              mov.b   r1, [r4]
  FFF1A4EC  02                rts
