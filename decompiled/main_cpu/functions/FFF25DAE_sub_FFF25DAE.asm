; ============================================================================
; Function: sub_FFF25DAE
; Address:  0xFFF25DAE - 0xFFF25DE6 (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26680 (sub_FFF2652E) [Code_Near_Call]
; ============================================================================

sub_FFF25DAE:
  ; XREF IN: 0xFFF26680(Code_Near_Call)
  FFF25DAE  FB3204AF0000      mov.l   #byte_AF04, r3  ; XREF OUT: 0x0000AF04:byte_AF04
  FFF25DB4  5835              movu.b  [r3], r5
  FFF25DB6  6604              mov.l   #0, r4
  FFF25DB8  6105              cmp     #0, r5
  FFF25DBA  2117              bne.b   loc_FFF25DD1  ; XREF OUT: 0xFFF25DD1:loc_FFF25DD1
  FFF25DBC  FB3203AF0000      mov.l   #byte_AF03, r3  ; XREF OUT: 0x0000AF03:byte_AF03
  FFF25DC2  5835              movu.b  [r3], r5
  FFF25DC4  6105              cmp     #0, r5
  FFF25DC6  200D              beq.b   loc_FFF25DD3  ; XREF OUT: 0xFFF25DD3:loc_FFF25DD3
  FFF25DC8  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF25DCE  F457              btst    #7, [r5].b
  FFF25DD0  13                beq.s   loc_FFF25DD3  ; XREF OUT: 0xFFF25DD3:loc_FFF25DD3
loc_FFF25DD1:
  ; XREF IN: 0xFFF25DBA(Code_Near_Jump)
  FFF25DD1  6614              mov.l   #1, r4
loc_FFF25DD3:
  ; XREF IN: 0xFFF25DC6(Code_Near_Jump), 0xFFF25DD0(Code_Near_Jump)
  FFF25DD3  5B11              movu.b  r1, r1
  FFF25DD5  6101              cmp     #0, r1
  FFF25DD7  2002              beq.b   loc_FFF25DD9  ; XREF OUT: 0xFFF25DD9:loc_FFF25DD9
loc_FFF25DD9:
  ; XREF IN: 0xFFF25DD7(Code_Near_Jump)
  FFF25DD9  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25DDF  7C04              btst    #0, r4
  FFF25DE1  FCED5227          bmgeu   #3, 27h[r5].b
  FFF25DE5  02                rts
