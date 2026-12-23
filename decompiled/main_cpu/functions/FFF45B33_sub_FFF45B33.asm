; ============================================================================
; Function: sub_FFF45B33
; Address:  0xFFF45B33 - 0xFFF45B68 (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF45944 (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45B33:
  ; XREF IN: 0xFFF45944(Code_Near_Call)
  FFF45B33  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45B39  6601              mov.l   #0, r1
  FFF45B3B  F55601            btst    #6, 1[r5].b
  FFF45B3E  2029              beq.b   loc_FFF45B67  ; XREF OUT: 0xFFF45B67:loc_FFF45B67
  FFF45B40  F15E01            bclr    #6, 1[r5].b
  FFF45B43  FB222DDC0000      mov.l   #byte_DC2D, r2  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45B49  F8291504          mov.w   #415h, [r2]
  FFF45B4D  FB329DDC0000      mov.l   #byte_DC9D, r3  ; XREF OUT: 0x0000DC9D:byte_DC9D
  FFF45B53  D43201            mov.w   [r3], 2[r2]
  FFF45B56  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45B5C  B84D              movu.w  2[r4], r5
  FFF45B5E  3C24FF            mov.b   #-1, 4[r2]
  FFF45B61  6255              add     #5, r5
  FFF45B63  904D              mov.w   r5, 2[r4]
  FFF45B65  6611              mov.l   #1, r1
loc_FFF45B67:
  ; XREF IN: 0xFFF45B3E(Code_Near_Jump)
  FFF45B67  02                rts
