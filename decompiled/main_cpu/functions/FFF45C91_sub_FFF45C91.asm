; ============================================================================
; Function: sub_FFF45C91
; Address:  0xFFF45C91 - 0xFFF45CD0 (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF45962 (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45C91:
  ; XREF IN: 0xFFF45962(Code_Near_Call)
  FFF45C91  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45C97  6601              mov.l   #0, r1
  FFF45C99  F55001            btst    #0, 1[r5].b
  FFF45C9C  2033              beq.b   loc_FFF45CCF  ; XREF OUT: 0xFFF45CCF:loc_FFF45CCF
  FFF45C9E  F15801            bclr    #0, 1[r5].b
  FFF45CA1  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45CA7  F859310C          mov.w   #0C31h, [r5]
  FFF45CAB  715102            add     #2, r5, r1
  FFF45CAE  FB22F0370000      mov.l   #byte_37F0, r2  ; XREF OUT: 0x000037F0:byte_37F0
  FFF45CB4  66A3              mov.l   #0Ah, r3
  FFF45CB6  7F8F              smovf
  FFF45CB8  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45CBE  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45CC4  3C5CFF            mov.b   #-1, 0Ch[r5]
  FFF45CC7  B84D              movu.w  2[r4], r5
  FFF45CC9  6611              mov.l   #1, r1
  FFF45CCB  62D5              add     #0Dh, r5
  FFF45CCD  904D              mov.w   r5, 2[r4]
loc_FFF45CCF:
  ; XREF IN: 0xFFF45C9C(Code_Near_Jump)
  FFF45CCF  02                rts
