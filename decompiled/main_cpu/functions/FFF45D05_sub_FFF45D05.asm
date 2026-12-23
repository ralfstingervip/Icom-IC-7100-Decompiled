; ============================================================================
; Function: sub_FFF45D05
; Address:  0xFFF45D05 - 0xFFF45D3A (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4596A (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45D05:
  ; XREF IN: 0xFFF4596A(Code_Near_Call)
  FFF45D05  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45D0B  6601              mov.l   #0, r1
  FFF45D0D  F55602            btst    #6, 2[r5].b
  FFF45D10  2029              beq.b   loc_FFF45D39  ; XREF OUT: 0xFFF45D39:loc_FFF45D39
  FFF45D12  F15E02            bclr    #6, 2[r5].b
  FFF45D15  FB222DDC0000      mov.l   #byte_DC2D, r2  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45D1B  F8295003          mov.w   #350h, [r2]
  FFF45D1F  FB32B6DC0000      mov.l   #byte_DCB6, r3  ; XREF OUT: 0x0000DCB6:byte_DCB6
  FFF45D25  C43202            mov.b   [r3], 2[r2]
  FFF45D28  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45D2E  B84D              movu.w  2[r4], r5
  FFF45D30  3C23FF            mov.b   #-1, 3[r2]
  FFF45D33  6245              add     #4, r5
  FFF45D35  904D              mov.w   r5, 2[r4]
  FFF45D37  6611              mov.l   #1, r1
loc_FFF45D39:
  ; XREF IN: 0xFFF45D10(Code_Near_Jump)
  FFF45D39  02                rts
