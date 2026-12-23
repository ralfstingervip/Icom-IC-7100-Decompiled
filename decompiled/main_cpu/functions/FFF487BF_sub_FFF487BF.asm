; ============================================================================
; Function: sub_FFF487BF
; Address:  0xFFF487BF - 0xFFF487F3 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49206 (sub_FFF46DA1) [Code_Near_Call]
; ============================================================================

sub_FFF487BF:
  ; XREF IN: 0xFFF49206(Code_Near_Call)
  FFF487BF  FB3227DD0000      mov.l   #byte_DD27, r3  ; XREF OUT: 0x0000DD27:byte_DD27
  FFF487C5  5835              movu.b  [r3], r5
  FFF487C7  6115              cmp     #1, r5
  FFF487C9  2015              beq.b   loc_FFF487DE  ; XREF OUT: 0xFFF487DE:loc_FFF487DE
  FFF487CB  FB42A4E10000      mov.l   #byte_E1A4, r4  ; XREF OUT: 0x0000E1A4:byte_E1A4
  FFF487D1  F84401            mov.b   #1, [r4]
  FFF487D4  FB42CE3F0000      mov.l   #byte_3FCE, r4  ; XREF OUT: 0x00003FCE:byte_3FCE
  FFF487DA  F849D007          mov.w   #7D0h, [r4]
loc_FFF487DE:
  ; XREF IN: 0xFFF487C9(Code_Near_Jump)
  FFF487DE  FB42D8E90000      mov.l   #byte_E9D8, r4  ; XREF OUT: 0x0000E9D8:byte_E9D8
  FFF487E4  5B11              movu.b  r1, r1
  FFF487E6  F84400            mov.b   #0, [r4]
  FFF487E9  6121              cmp     #2, r1
  FFF487EB  FCD13001          sceq.b  1[r3]
  FFF487EF  F83401            mov.b   #1, [r3]
  FFF487F2  02                rts
