; ============================================================================
; Function: sub_FFF453C8
; Address:  0xFFF453C8 - 0xFFF453E0 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EDB2 (sub_FFF4ED9B) [Code_Near_Call]
; ============================================================================

sub_FFF453C8:
  ; XREF IN: 0xFFF4EDB2(Code_Near_Call)
  FFF453C8  FB32B4DC0000      mov.l   #byte_DCB4, r3  ; XREF OUT: 0x0000DCB4:byte_DCB4
  FFF453CE  5B11              movu.b  r1, r1
  FFF453D0  4431              cmp     [r3], r1
  FFF453D2  200D              beq.b   loc_FFF453DF  ; XREF OUT: 0xFFF453DF:loc_FFF453DF
  FFF453D4  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF453DA  F15702            bset    #7, 2[r5].b
  FFF453DD  C331              mov.b   r1, [r3]
loc_FFF453DF:
  ; XREF IN: 0xFFF453D2(Code_Near_Jump)
  FFF453DF  02                rts
