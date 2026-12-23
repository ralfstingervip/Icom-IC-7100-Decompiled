; ============================================================================
; Function: sub_FFF45B9D
; Address:  0xFFF45B9D - 0xFFF45BD2 (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4594E (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45B9D:
  ; XREF IN: 0xFFF4594E(Code_Near_Call)
  FFF45B9D  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45BA3  6601              mov.l   #0, r1
  FFF45BA5  F55401            btst    #4, 1[r5].b
  FFF45BA8  2029              beq.b   loc_FFF45BD1  ; XREF OUT: 0xFFF45BD1:loc_FFF45BD1
  FFF45BAA  F15C01            bclr    #4, 1[r5].b
  FFF45BAD  FB222DDC0000      mov.l   #byte_DC2D, r2  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45BB3  F8292004          mov.w   #420h, [r2]
  FFF45BB7  FB32A1DC0000      mov.l   #byte_DCA1, r3  ; XREF OUT: 0x0000DCA1:byte_DCA1
  FFF45BBD  D43201            mov.w   [r3], 2[r2]
  FFF45BC0  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45BC6  B84D              movu.w  2[r4], r5
  FFF45BC8  3C24FF            mov.b   #-1, 4[r2]
  FFF45BCB  6255              add     #5, r5
  FFF45BCD  904D              mov.w   r5, 2[r4]
  FFF45BCF  6611              mov.l   #1, r1
loc_FFF45BD1:
  ; XREF IN: 0xFFF45BA8(Code_Near_Jump)
  FFF45BD1  02                rts
