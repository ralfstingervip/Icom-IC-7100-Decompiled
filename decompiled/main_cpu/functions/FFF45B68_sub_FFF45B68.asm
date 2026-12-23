; ============================================================================
; Function: sub_FFF45B68
; Address:  0xFFF45B68 - 0xFFF45B9D (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF45949 (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45B68:
  ; XREF IN: 0xFFF45949(Code_Near_Call)
  FFF45B68  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45B6E  6601              mov.l   #0, r1
  FFF45B70  F55501            btst    #5, 1[r5].b
  FFF45B73  2029              beq.b   loc_FFF45B9C  ; XREF OUT: 0xFFF45B9C:loc_FFF45B9C
  FFF45B75  F15D01            bclr    #5, 1[r5].b
  FFF45B78  FB222DDC0000      mov.l   #byte_DC2D, r2  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45B7E  F8291604          mov.w   #416h, [r2]
  FFF45B82  FB329FDC0000      mov.l   #byte_DC9F, r3  ; XREF OUT: 0x0000DC9F:byte_DC9F
  FFF45B88  D43201            mov.w   [r3], 2[r2]
  FFF45B8B  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45B91  B84D              movu.w  2[r4], r5
  FFF45B93  3C24FF            mov.b   #-1, 4[r2]
  FFF45B96  6255              add     #5, r5
  FFF45B98  904D              mov.w   r5, 2[r4]
  FFF45B9A  6611              mov.l   #1, r1
loc_FFF45B9C:
  ; XREF IN: 0xFFF45B73(Code_Near_Jump)
  FFF45B9C  02                rts
