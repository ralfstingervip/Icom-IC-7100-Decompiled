; ============================================================================
; Function: sub_FFF6457D
; Address:  0xFFF6457D - 0xFFF645B6 (size=57 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF645B6 (sub_FFF645B6) [Code_Near_Call]
;   <- 0xFFF6483B (sub_FFF647EA) [Code_Near_Call]
; ============================================================================

sub_FFF6457D:
  ; XREF IN: 0xFFF645B6(Code_Near_Call), 0xFFF6483B(Code_Near_Call)
  FFF6457D  FB523C190000      mov.l   #byte_193C, r5  ; XREF OUT: 0x0000193C:byte_193C
  FFF64583  FB321C180000      mov.l   #byte_181C, r3  ; XREF OUT: 0x0000181C:byte_181C
  FFF64589  EC55              mov.l   [r5], r5
  FFF6458B  AB34              mov.l   30h[r3], r4
  FFF6458D  4B15              add     r1, r5
  FFF6458F  6104              cmp     #0, r4
  FFF64591  201A              beq.b   loc_FFF645AB  ; XREF OUT: 0xFFF645AB:loc_FFF645AB
  FFF64593  6105              cmp     #0, r5
  FFF64595  2916              blt.b   loc_FFF645AB  ; XREF OUT: 0xFFF645AB:loc_FFF645AB
  FFF64597  FB2234190000      mov.l   #byte_1934, r2  ; XREF OUT: 0x00001934:byte_1934
  FFF6459D  4754              cmp     r5, r4
  FFF6459F  2408              bgtu.b  loc_FFF645A7  ; XREF OUT: 0xFFF645A7:loc_FFF645A7
  FFF645A1  EC25              mov.l   [r2], r5
  FFF645A3  4B45              add     r4, r5
  FFF645A5  2E0E              bra.b   loc_FFF645B3  ; XREF OUT: 0xFFF645B3:loc_FFF645B3
loc_FFF645A7:
  ; XREF IN: 0xFFF6459F(Code_Near_Jump)
  FFF645A7  068825            add     [r2].l, r5
  FFF645AA  09                bra.s   loc_FFF645B3  ; XREF OUT: 0xFFF645B3:loc_FFF645B3
loc_FFF645AB:
  ; XREF IN: 0xFFF64591(Code_Near_Jump), 0xFFF64595(Code_Near_Jump)
  FFF645AB  FB2234190000      mov.l   #byte_1934, r2  ; XREF OUT: 0x00001934:byte_1934
  FFF645B1  EC25              mov.l   [r2], r5
loc_FFF645B3:
  ; XREF IN: 0xFFF645A5(Code_Near_Jump), 0xFFF645AA(Code_Near_Jump)
  FFF645B3  EF51              mov.l   r5, r1
  FFF645B5  02                rts
