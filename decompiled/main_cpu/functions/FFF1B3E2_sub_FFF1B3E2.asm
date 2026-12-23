; ============================================================================
; Function: sub_FFF1B3E2
; Address:  0xFFF1B3E2 - 0xFFF1B3FF (size=29 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF15D7D (sub_FFF15D58) [Code_Near_Call]
;   <- 0xFFF15DF1 (sub_FFF15DD7) [Code_Near_Call]
;   <- 0xFFF15F13 (sub_FFF15E38) [Code_Near_Call]
;   <- 0xFFF15F6A (sub_FFF15F59) [Code_Near_Call]
;   <- 0xFFF16008 (sub_FFF15FF2) [Code_Near_Call]
;   <- 0xFFF1605C (sub_FFF1604D) [Code_Near_Call]
;   <- 0xFFF1B3A4 (sub_FFF1B387) [Code_Near_Call]
;   <- 0xFFF2A65C (sub_FFF2A64F) [Code_Near_Call]
; ============================================================================

sub_FFF1B3E2:
  ; XREF IN: 0xFFF15D7D(Code_Near_Call), 0xFFF15DF1(Code_Near_Call), 0xFFF15F13(Code_Near_Call), 0xFFF15F6A(Code_Near_Call), 0xFFF16008(Code_Near_Call), 0xFFF1605C(Code_Near_Call), 0xFFF1B3A4(Code_Near_Call), 0xFFF2A65C(Code_Near_Call)
  FFF1B3E2  5815              movu.b  [r1], r5
  FFF1B3E4  6604              mov.l   #0, r4
  FFF1B3E6  755581            cmp     #-7Fh, r5
  FFF1B3E9  2913              blt.b   loc_FFF1B3FC  ; XREF OUT: 0xFFF1B3FC:loc_FFF1B3FC
  FFF1B3EB  75559F            cmp     #-61h, r5
  FFF1B3EE  2B0C              ble.b   loc_FFF1B3FA  ; XREF OUT: 0xFFF1B3FA:loc_FFF1B3FA
  FFF1B3F0  7555E0            cmp     #-20h, r5
  FFF1B3F3  2909              blt.b   loc_FFF1B3FC  ; XREF OUT: 0xFFF1B3FC:loc_FFF1B3FC
  FFF1B3F5  7555EF            cmp     #-11h, r5
  FFF1B3F8  2A04              bgt.b   loc_FFF1B3FC  ; XREF OUT: 0xFFF1B3FC:loc_FFF1B3FC
loc_FFF1B3FA:
  ; XREF IN: 0xFFF1B3EE(Code_Near_Jump)
  FFF1B3FA  6614              mov.l   #1, r4
loc_FFF1B3FC:
  ; XREF IN: 0xFFF1B3E9(Code_Near_Jump), 0xFFF1B3F3(Code_Near_Jump), 0xFFF1B3F8(Code_Near_Jump)
  FFF1B3FC  EF41              mov.l   r4, r1
  FFF1B3FE  02                rts
