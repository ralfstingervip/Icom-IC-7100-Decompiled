; ============================================================================
; Function: sub_FFF45C50
; Address:  0xFFF45C50 - 0xFFF45C91 (size=65 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4595D (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45C50:
  ; XREF IN: 0xFFF4595D(Code_Near_Call)
  FFF45C50  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45C56  6601              mov.l   #0, r1
  FFF45C58  F55101            btst    #1, 1[r5].b
  FFF45C5B  2035              beq.b   loc_FFF45C90  ; XREF OUT: 0xFFF45C90:loc_FFF45C90
  FFF45C5D  F15901            bclr    #1, 1[r5].b
  FFF45C60  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45C66  F8593012          mov.w   #1230h, [r5]
  FFF45C6A  715102            add     #2, r5, r1
  FFF45C6D  FB22E0370000      mov.l   #byte_37E0, r2  ; XREF OUT: 0x000037E0:byte_37E0
  FFF45C73  754310            mov.l   #10h, r3
  FFF45C76  7F8F              smovf
  FFF45C78  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45C7E  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45C84  3CD2FF            mov.b   #-1, 12h[r5]
  FFF45C87  B84D              movu.w  2[r4], r5
  FFF45C89  6611              mov.l   #1, r1
  FFF45C8B  715513            add     #13h, r5, r5
  FFF45C8E  904D              mov.w   r5, 2[r4]
loc_FFF45C90:
  ; XREF IN: 0xFFF45C5B(Code_Near_Jump)
  FFF45C90  02                rts
