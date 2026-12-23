; ============================================================================
; Function: sub_FFF45C11
; Address:  0xFFF45C11 - 0xFFF45C50 (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF45958 (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45C11:
  ; XREF IN: 0xFFF45958(Code_Near_Call)
  FFF45C11  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45C17  6601              mov.l   #0, r1
  FFF45C19  F55201            btst    #2, 1[r5].b
  FFF45C1C  2033              beq.b   loc_FFF45C4F  ; XREF OUT: 0xFFF45C4F:loc_FFF45C4F
  FFF45C1E  F15A01            bclr    #2, 1[r5].b
  FFF45C21  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45C27  F859220E          mov.w   #0E22h, [r5]
  FFF45C2B  715102            add     #2, r5, r1
  FFF45C2E  FB22A8DC0000      mov.l   #byte_DCA8, r2  ; XREF OUT: 0x0000DCA8:byte_DCA8
  FFF45C34  66C3              mov.l   #0Ch, r3
  FFF45C36  7F8F              smovf
  FFF45C38  FB522DDC0000      mov.l   #byte_DC2D, r5  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45C3E  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45C44  3C5EFF            mov.b   #-1, 0Eh[r5]
  FFF45C47  B84D              movu.w  2[r4], r5
  FFF45C49  6611              mov.l   #1, r1
  FFF45C4B  62F5              add     #0Fh, r5
  FFF45C4D  904D              mov.w   r5, 2[r4]
loc_FFF45C4F:
  ; XREF IN: 0xFFF45C1C(Code_Near_Jump)
  FFF45C4F  02                rts
