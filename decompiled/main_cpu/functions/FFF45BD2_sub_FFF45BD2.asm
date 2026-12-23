; ============================================================================
; Function: sub_FFF45BD2
; Address:  0xFFF45BD2 - 0xFFF45C11 (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF45953 (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45BD2:
  ; XREF IN: 0xFFF45953(Code_Near_Call)
  FFF45BD2  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45BD8  6601              mov.l   #0, r1
  FFF45BDA  F55301            btst    #3, 1[r5].b
  FFF45BDD  2033              beq.b   loc_FFF45C10  ; XREF OUT: 0xFFF45C10:loc_FFF45C10
  FFF45BDF  F15B01            bclr    #3, 1[r5].b
  FFF45BE2  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45BE8  F8592107          mov.w   #721h, [r5]
  FFF45BEC  715102            add     #2, r5, r1
  FFF45BEF  FB22A3DC0000      mov.l   #byte_DCA3, r2  ; XREF OUT: 0x0000DCA3:byte_DCA3
  FFF45BF5  6653              mov.l   #5, r3
  FFF45BF7  7F8F              smovf
  FFF45BF9  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45BFF  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45C05  3C57FF            mov.b   #-1, 7[r5]
  FFF45C08  B84D              movu.w  2[r4], r5
  FFF45C0A  6611              mov.l   #1, r1
  FFF45C0C  6285              add     #8, r5
  FFF45C0E  904D              mov.w   r5, 2[r4]
loc_FFF45C10:
  ; XREF IN: 0xFFF45BDD(Code_Near_Jump)
  FFF45C10  02                rts
