; ============================================================================
; Function: sub_FFF20F77
; Address:  0xFFF20F77 - 0xFFF20F9F (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF20FE4 (sub_FFF20FC7) [Code_Near_Call]
;   <- 0xFFF2101E (sub_FFF21001) [Code_Near_Call]
; ============================================================================

sub_FFF20F77:
  ; XREF IN: 0xFFF20FE4(Code_Near_Call), 0xFFF2101E(Code_Near_Call), 0xFFF087A6(Data_Offset)
  FFF20F77  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20F7D  7C01              btst    #0, r1
  FFF20F7F  FCF052            bmgeu   #4, [r5].b
  FFF20F82  5B11              movu.b  r1, r1
  FFF20F84  6101              cmp     #0, r1
  FFF20F86  2010              beq.b   loc_FFF20F96  ; XREF OUT: 0xFFF20F96:loc_FFF20F96
  FFF20F88  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF20F8E  3CB900            mov.b   #0, 19h[r3]
  FFF20F91  F453              btst    #3, [r5].b
  FFF20F93  13                beq.s   loc_FFF20F96  ; XREF OUT: 0xFFF20F96:loc_FFF20F96
  FFF20F94  F05B              bclr    #3, [r5].b
loc_FFF20F96:
  ; XREF IN: 0xFFF20F86(Code_Near_Jump), 0xFFF20F93(Code_Near_Jump)
  FFF20F96  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF20F9C  F054              bset    #4, [r5].b
  FFF20F9E  02                rts
