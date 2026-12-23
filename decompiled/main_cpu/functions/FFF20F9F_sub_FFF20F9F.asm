; ============================================================================
; Function: sub_FFF20F9F
; Address:  0xFFF20F9F - 0xFFF20FC7 (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF20FF8 (sub_FFF20FC7) [Code_Near_Call]
;   <- 0xFFF21032 (sub_FFF21001) [Code_Near_Call]
; ============================================================================

sub_FFF20F9F:
  ; XREF IN: 0xFFF20FF8(Code_Near_Call), 0xFFF21032(Code_Near_Call), 0xFFF0879D(Data_Offset)
  FFF20F9F  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20FA5  7C01              btst    #0, r1
  FFF20FA7  FCEC52            bmgeu   #3, [r5].b
  FFF20FAA  5B11              movu.b  r1, r1
  FFF20FAC  6101              cmp     #0, r1
  FFF20FAE  2010              beq.b   loc_FFF20FBE  ; XREF OUT: 0xFFF20FBE:loc_FFF20FBE
  FFF20FB0  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF20FB6  3CB901            mov.b   #1, 19h[r3]
  FFF20FB9  F454              btst    #4, [r5].b
  FFF20FBB  13                beq.s   loc_FFF20FBE  ; XREF OUT: 0xFFF20FBE:loc_FFF20FBE
  FFF20FBC  F05C              bclr    #4, [r5].b
loc_FFF20FBE:
  ; XREF IN: 0xFFF20FAE(Code_Near_Jump), 0xFFF20FBB(Code_Near_Jump)
  FFF20FBE  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF20FC4  F054              bset    #4, [r5].b
  FFF20FC6  02                rts
