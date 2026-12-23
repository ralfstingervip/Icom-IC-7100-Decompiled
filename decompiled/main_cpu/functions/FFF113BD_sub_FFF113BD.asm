; ============================================================================
; Function: sub_FFF113BD
; Address:  0xFFF113BD - 0xFFF113ED (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11648 (sub_FFF11420) [Code_Near_Call]
; ============================================================================

sub_FFF113BD:
  ; XREF IN: 0xFFF11648(Code_Near_Call)
  FFF113BD  6604              mov.l   #0, r4
  FFF113BF  5B3F              movu.b  r3, r15
  FFF113C1  2E27              bra.b   loc_FFF113E8  ; XREF OUT: 0xFFF113E8:loc_FFF113E8
loc_FFF113C3:
  ; XREF IN: 0xFFF113EA(Code_Near_Jump)
  FFF113C3  5825              movu.b  [r2], r5
  FFF113C5  FF2314            add     r1, r4, r3
  FFF113C8  755530            cmp     #30h, r5 ; '0'
  FFF113CB  2907              blt.b   loc_FFF113D2  ; XREF OUT: 0xFFF113D2:loc_FFF113D2
  FFF113CD  755539            cmp     #39h, r5 ; '9'
  FFF113D0  2B11              ble.b   loc_FFF113E1  ; XREF OUT: 0xFFF113E1:loc_FFF113E1
loc_FFF113D2:
  ; XREF IN: 0xFFF113CB(Code_Near_Jump)
  FFF113D2  61F5              cmp     #0Fh, r5
  FFF113D4  200D              beq.b   loc_FFF113E1  ; XREF OUT: 0xFFF113E1:loc_FFF113E1
  FFF113D6  75552D            cmp     #2Dh, r5 ; '-'
  FFF113D9  10                beq.s   loc_FFF113E1  ; XREF OUT: 0xFFF113E1:loc_FFF113E1
  FFF113DA  75553A            cmp     #3Ah, r5 ; ':'
  FFF113DD  14                beq.s   loc_FFF113E1  ; XREF OUT: 0xFFF113E1:loc_FFF113E1
  FFF113DE  C335              mov.b   r5, [r3]
  FFF113E0  0C                bra.s   loc_FFF113E4  ; XREF OUT: 0xFFF113E4:loc_FFF113E4
loc_FFF113E1:
  ; XREF IN: 0xFFF113D0(Code_Near_Jump), 0xFFF113D4(Code_Near_Jump), 0xFFF113D9(Code_Near_Jump), 0xFFF113DD(Code_Near_Jump)
  FFF113E1  F83404            mov.b   #4, [r3]
loc_FFF113E4:
  ; XREF IN: 0xFFF113E0(Code_Near_Jump)
  FFF113E4  6214              add     #1, r4
  FFF113E6  6212              add     #1, r2
loc_FFF113E8:
  ; XREF IN: 0xFFF113C1(Code_Near_Jump)
  FFF113E8  47F4              cmp     r15, r4
  FFF113EA  29D9              blt.b   loc_FFF113C3  ; XREF OUT: 0xFFF113C3:loc_FFF113C3
  FFF113EC  02                rts
