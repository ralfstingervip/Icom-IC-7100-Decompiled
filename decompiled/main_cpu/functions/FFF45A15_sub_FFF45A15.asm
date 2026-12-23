; ============================================================================
; Function: sub_FFF45A15
; Address:  0xFFF45A15 - 0xFFF45A55 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4592B (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45A15:
  ; XREF IN: 0xFFF4592B(Code_Near_Call)
  FFF45A15  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45A1B  6601              mov.l   #0, r1
  FFF45A1D  F455              btst    #5, [r5].b
  FFF45A1F  2035              beq.b   loc_FFF45A54  ; XREF OUT: 0xFFF45A54:loc_FFF45A54
  FFF45A21  F05D              bclr    #5, [r5].b
  FFF45A23  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45A29  F8590329          mov.w   #2903h, [r5]
  FFF45A2D  715102            add     #2, r5, r1
  FFF45A30  FB2267DC0000      mov.l   #byte_DC67, r2  ; XREF OUT: 0x0000DC67:byte_DC67
  FFF45A36  754327            mov.l   #27h, r3 ; '''
  FFF45A39  7F8F              smovf
  FFF45A3B  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45A41  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45A47  F95429FF          mov.b   #-1, 29h[r5]
  FFF45A4B  B84D              movu.w  2[r4], r5
  FFF45A4D  6611              mov.l   #1, r1
  FFF45A4F  71552A            add     #2Ah, r5, r5 ; '*'
  FFF45A52  904D              mov.w   r5, 2[r4]
loc_FFF45A54:
  ; XREF IN: 0xFFF45A1F(Code_Near_Jump)
  FFF45A54  02                rts
