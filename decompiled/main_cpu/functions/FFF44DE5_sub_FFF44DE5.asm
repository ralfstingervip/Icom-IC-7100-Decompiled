; ============================================================================
; Function: sub_FFF44DE5
; Address:  0xFFF44DE5 - 0xFFF44E04 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EDD4 (sub_FFF4EDBF) [Code_Near_Call]
; ============================================================================

sub_FFF44DE5:
  ; XREF IN: 0xFFF4EDD4(Code_Near_Call)
  FFF44DE5  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44DEB  F444              btst    #4, [r4].b
  FFF44DED  FCDB52            scgeu.l r5
  FFF44DF0  5B11              movu.b  r1, r1
  FFF44DF2  4715              cmp     r1, r5
  FFF44DF4  200F              beq.b   loc_FFF44E03  ; XREF OUT: 0xFFF44E03:loc_FFF44E03
  FFF44DF6  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44DFC  F056              bset    #6, [r5].b
  FFF44DFE  7C01              btst    #0, r1
  FFF44E00  FCF042            bmgeu   #4, [r4].b
loc_FFF44E03:
  ; XREF IN: 0xFFF44DF4(Code_Near_Jump)
  FFF44E03  02                rts
