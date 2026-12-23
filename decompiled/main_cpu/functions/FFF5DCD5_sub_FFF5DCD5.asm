; ============================================================================
; Function: sub_FFF5DCD5
; Address:  0xFFF5DCD5 - 0xFFF5DCFF (size=42 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5F093 (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF63334 (sub_FFF63319) [Code_Near_Call]
; ============================================================================

sub_FFF5DCD5:
  ; XREF IN: 0xFFF5F093(Code_Near_Call), 0xFFF63334(Code_Near_Call)
  FFF5DCD5  EF15              mov.l   r1, r5
  FFF5DCD7  6101              cmp     #0, r1
  FFF5DCD9  2010              beq.b   loc_FFF5DCE9  ; XREF OUT: 0xFFF5DCE9:loc_FFF5DCE9
  FFF5DCDB  FB1227160100      mov.l   #byte_11627, r1  ; XREF OUT: 0x00011627:byte_11627
  FFF5DCE1  EF52              mov.l   r5, r2
  FFF5DCE3  FB36FF            mov.l   #-1, r3
  FFF5DCE6  7F87              smovu
  FFF5DCE8  0A                bra.s   loc_FFF5DCF2  ; XREF OUT: 0xFFF5DCF2:loc_FFF5DCF2
loc_FFF5DCE9:
  ; XREF IN: 0xFFF5DCD9(Code_Near_Jump)
  FFF5DCE9  FB5227160100      mov.l   #byte_11627, r5  ; XREF OUT: 0x00011627:byte_11627
  FFF5DCEF  F85400            mov.b   #0, [r5]
loc_FFF5DCF2:
  ; XREF IN: 0xFFF5DCE8(Code_Near_Jump)
  FFF5DCF2  FB4298140000      mov.l   #byte_1498, r4  ; XREF OUT: 0x00001498:byte_1498
  FFF5DCF8  F8423A690000      mov.l   #byte_693A, [r4]  ; XREF OUT: 0x0000693A:byte_693A
  FFF5DCFE  02                rts
