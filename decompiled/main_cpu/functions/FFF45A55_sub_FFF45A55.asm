; ============================================================================
; Function: sub_FFF45A55
; Address:  0xFFF45A55 - 0xFFF45A88 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF45930 (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45A55:
  ; XREF IN: 0xFFF45930(Code_Near_Call)
  FFF45A55  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45A5B  6601              mov.l   #0, r1
  FFF45A5D  F454              btst    #4, [r5].b
  FFF45A5F  2028              beq.b   loc_FFF45A87  ; XREF OUT: 0xFFF45A87:loc_FFF45A87
  FFF45A61  F05C              bclr    #4, [r5].b
  FFF45A63  FB222DDC0000      mov.l   #byte_DC2D, r2  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45A69  F8290503          mov.w   #305h, [r2]
  FFF45A6D  FB328EDC0000      mov.l   #byte_DC8E, r3  ; XREF OUT: 0x0000DC8E:byte_DC8E
  FFF45A73  C43202            mov.b   [r3], 2[r2]
  FFF45A76  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45A7C  B84D              movu.w  2[r4], r5
  FFF45A7E  3C23FF            mov.b   #-1, 3[r2]
  FFF45A81  6245              add     #4, r5
  FFF45A83  904D              mov.w   r5, 2[r4]
  FFF45A85  6611              mov.l   #1, r1
loc_FFF45A87:
  ; XREF IN: 0xFFF45A5F(Code_Near_Jump)
  FFF45A87  02                rts
