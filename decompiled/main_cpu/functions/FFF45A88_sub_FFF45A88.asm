; ============================================================================
; Function: sub_FFF45A88
; Address:  0xFFF45A88 - 0xFFF45AC5 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF45935 (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45A88:
  ; XREF IN: 0xFFF45935(Code_Near_Call)
  FFF45A88  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45A8E  6601              mov.l   #0, r1
  FFF45A90  F453              btst    #3, [r5].b
  FFF45A92  2032              beq.b   loc_FFF45AC4  ; XREF OUT: 0xFFF45AC4:loc_FFF45AC4
  FFF45A94  F05B              bclr    #3, [r5].b
  FFF45A96  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45A9C  F8590708          mov.w   #807h, [r5]
  FFF45AA0  715102            add     #2, r5, r1
  FFF45AA3  FB228FDC0000      mov.l   #byte_DC8F, r2  ; XREF OUT: 0x0000DC8F:byte_DC8F
  FFF45AA9  6663              mov.l   #6, r3
  FFF45AAB  7F8F              smovf
  FFF45AAD  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45AB3  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45AB9  3C58FF            mov.b   #-1, 8[r5]
  FFF45ABC  B84D              movu.w  2[r4], r5
  FFF45ABE  6611              mov.l   #1, r1
  FFF45AC0  6295              add     #9, r5
  FFF45AC2  904D              mov.w   r5, 2[r4]
loc_FFF45AC4:
  ; XREF IN: 0xFFF45A92(Code_Near_Jump)
  FFF45AC4  02                rts
