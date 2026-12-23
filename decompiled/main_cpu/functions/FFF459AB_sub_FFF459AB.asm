; ============================================================================
; Function: sub_FFF459AB
; Address:  0xFFF459AB - 0xFFF459DE (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF458E3 (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF459AB:
  ; XREF IN: 0xFFF458E3(Code_Near_Call)
  FFF459AB  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF459B1  6601              mov.l   #0, r1
  FFF459B3  F457              btst    #7, [r5].b
  FFF459B5  2028              beq.b   loc_FFF459DD  ; XREF OUT: 0xFFF459DD:loc_FFF459DD
  FFF459B7  F05F              bclr    #7, [r5].b
  FFF459B9  FB222DDC0000      mov.l   #byte_DC2D, r2  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF459BF  F8290003          mov.w   #300h, [r2]
  FFF459C3  FB3264DC0000      mov.l   #byte_DC64, r3  ; XREF OUT: 0x0000DC64:byte_DC64
  FFF459C9  C43202            mov.b   [r3], 2[r2]
  FFF459CC  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF459D2  B84D              movu.w  2[r4], r5
  FFF459D4  3C23FF            mov.b   #-1, 3[r2]
  FFF459D7  6245              add     #4, r5
  FFF459D9  904D              mov.w   r5, 2[r4]
  FFF459DB  6611              mov.l   #1, r1
loc_FFF459DD:
  ; XREF IN: 0xFFF459B5(Code_Near_Jump)
  FFF459DD  02                rts
