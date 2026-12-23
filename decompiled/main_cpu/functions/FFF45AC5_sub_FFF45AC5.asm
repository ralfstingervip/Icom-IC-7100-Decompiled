; ============================================================================
; Function: sub_FFF45AC5
; Address:  0xFFF45AC5 - 0xFFF45AFE (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4593A (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45AC5:
  ; XREF IN: 0xFFF4593A(Code_Near_Call)
  FFF45AC5  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45ACB  6601              mov.l   #0, r1
  FFF45ACD  F452              btst    #2, [r5].b
  FFF45ACF  202E              beq.b   loc_FFF45AFD  ; XREF OUT: 0xFFF45AFD:loc_FFF45AFD
  FFF45AD1  FB42DE370000      mov.l   #byte_37DE, r4  ; XREF OUT: 0x000037DE:byte_37DE
  FFF45AD7  F05A              bclr    #2, [r5].b
  FFF45AD9  5C45              movu.w  [r4], r5
  FFF45ADB  FB322DDC0000      mov.l   #byte_DC2D, r3  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45AE1  FD8854            shlr    #8, r5, r4
  FFF45AE4  F8390A04          mov.w   #40Ah, [r3]
  FFF45AE8  80B4              mov.b   r4, 2[r3]
  FFF45AEA  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45AF0  80BD              mov.b   r5, 3[r3]
  FFF45AF2  B84D              movu.w  2[r4], r5
  FFF45AF4  3C34FF            mov.b   #-1, 4[r3]
  FFF45AF7  6255              add     #5, r5
  FFF45AF9  904D              mov.w   r5, 2[r4]
  FFF45AFB  6611              mov.l   #1, r1
loc_FFF45AFD:
  ; XREF IN: 0xFFF45ACF(Code_Near_Jump)
  FFF45AFD  02                rts
