; ============================================================================
; Function: sub_FFF4DD8B
; Address:  0xFFF4DD8B - 0xFFF4DDEF (size=100 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3F527 (sub_FFF3F511) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF44E23 (sub_FFF44E23) [Code_Near_Call]
;   -> 0xFFF445C9 (sub_FFF445C9) [Code_Near_Call]
;   -> 0xFFF4F318 (sub_FFF4F318) [Code_Near_Call]
; ============================================================================

sub_FFF4DD8B:
  ; XREF IN: 0xFFF3F527(Code_Near_Call)
  FFF4DD8B  6E67              pushm   r6-r7
  FFF4DD8D  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF4DD93  F457              btst    #7, [r5].b
  FFF4DD95  213B              bne.b   loc_FFF4DDD0  ; XREF OUT: 0xFFF4DDD0:loc_FFF4DDD0
  FFF4DD97  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF4DD9D  B247              movu.b  8[r4], r7
  FFF4DD9F  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF4DDA5  64F7              and     #0Fh, r7
  FFF4DDA7  F457              btst    #7, [r5].b
  FFF4DDA9  FCDB52            scgeu.l r5
  FFF4DDAC  FB2214D60000      mov.l   #byte_D614, r2  ; XREF OUT: 0x0000D614:byte_D614
  FFF4DDB2  EF56              mov.l   r5, r6
  FFF4DDB4  4427              cmp     [r2], r7
  FFF4DDB6  210C              bne.b   loc_FFF4DDC2  ; XREF OUT: 0xFFF4DDC2:loc_FFF4DDC2
  FFF4DDB8  FB3215D60000      mov.l   #byte_D615, r3  ; XREF OUT: 0x0000D615:byte_D615
  FFF4DDBE  4436              cmp     [r3], r6
  FFF4DDC0  201C              beq.b   loc_FFF4DDDC  ; XREF OUT: 0xFFF4DDDC:loc_FFF4DDDC
loc_FFF4DDC2:
  ; XREF IN: 0xFFF4DDB6(Code_Near_Jump)
  FFF4DDC2  056170FF          bsr.a   sub_FFF44E23  ; XREF OUT: 0xFFF44E23:sub_FFF44E23
  FFF4DDC6  050368FF          bsr.a   sub_FFF445C9  ; XREF OUT: 0xFFF445C9:sub_FFF445C9
  FFF4DDCA  054E1500          bsr.a   sub_FFF4F318  ; XREF OUT: 0xFFF4F318:sub_FFF4F318
  FFF4DDCE  2E0E              bra.b   loc_FFF4DDDC  ; XREF OUT: 0xFFF4DDDC:loc_FFF4DDDC
loc_FFF4DDD0:
  ; XREF IN: 0xFFF4DD95(Code_Near_Jump)
  FFF4DDD0  FB2214D60000      mov.l   #byte_D614, r2  ; XREF OUT: 0x0000D614:byte_D614
  FFF4DDD6  F824FF            mov.b   #-1, [r2]
  FFF4DDD9  3F6702            rtsd    #8, r6-r7
loc_FFF4DDDC:
  ; XREF IN: 0xFFF4DDC0(Code_Near_Jump), 0xFFF4DDCE(Code_Near_Jump)
  FFF4DDDC  FB2214D60000      mov.l   #byte_D614, r2  ; XREF OUT: 0x0000D614:byte_D614
  FFF4DDE2  FB3215D60000      mov.l   #byte_D615, r3  ; XREF OUT: 0x0000D615:byte_D615
  FFF4DDE8  C327              mov.b   r7, [r2]
  FFF4DDEA  C336              mov.b   r6, [r3]
  FFF4DDEC  3F6702            rtsd    #8, r6-r7
