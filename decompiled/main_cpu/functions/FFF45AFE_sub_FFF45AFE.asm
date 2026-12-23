; ============================================================================
; Function: sub_FFF45AFE
; Address:  0xFFF45AFE - 0xFFF45B33 (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4593F (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45AFE:
  ; XREF IN: 0xFFF4593F(Code_Near_Call)
  FFF45AFE  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45B04  6601              mov.l   #0, r1
  FFF45B06  F55701            btst    #7, 1[r5].b
  FFF45B09  2029              beq.b   loc_FFF45B32  ; XREF OUT: 0xFFF45B32:loc_FFF45B32
  FFF45B0B  F15F01            bclr    #7, 1[r5].b
  FFF45B0E  FB222DDC0000      mov.l   #byte_DC2D, r2  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45B14  F8291404          mov.w   #414h, [r2]
  FFF45B18  FB329BDC0000      mov.l   #byte_DC9B, r3  ; XREF OUT: 0x0000DC9B:byte_DC9B
  FFF45B1E  D43201            mov.w   [r3], 2[r2]
  FFF45B21  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45B27  B84D              movu.w  2[r4], r5
  FFF45B29  3C24FF            mov.b   #-1, 4[r2]
  FFF45B2C  6255              add     #5, r5
  FFF45B2E  904D              mov.w   r5, 2[r4]
  FFF45B30  6611              mov.l   #1, r1
loc_FFF45B32:
  ; XREF IN: 0xFFF45B09(Code_Near_Jump)
  FFF45B32  02                rts
