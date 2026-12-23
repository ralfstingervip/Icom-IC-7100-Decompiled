; ============================================================================
; Function: sub_FFF45CD0
; Address:  0xFFF45CD0 - 0xFFF45D05 (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF45966 (sub_FFF458BE) [Code_Near_Call]
; ============================================================================

sub_FFF45CD0:
  ; XREF IN: 0xFFF45966(Code_Near_Call)
  FFF45CD0  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45CD6  6601              mov.l   #0, r1
  FFF45CD8  F55702            btst    #7, 2[r5].b
  FFF45CDB  2029              beq.b   loc_FFF45D04  ; XREF OUT: 0xFFF45D04:loc_FFF45D04
  FFF45CDD  F15F02            bclr    #7, 2[r5].b
  FFF45CE0  FB222DDC0000      mov.l   #byte_DC2D, r2  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45CE6  F8294004          mov.w   #440h, [r2]
  FFF45CEA  FB32B4DC0000      mov.l   #byte_DCB4, r3  ; XREF OUT: 0x0000DCB4:byte_DCB4
  FFF45CF0  D43201            mov.w   [r3], 2[r2]
  FFF45CF3  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45CF9  B84D              movu.w  2[r4], r5
  FFF45CFB  3C24FF            mov.b   #-1, 4[r2]
  FFF45CFE  6255              add     #5, r5
  FFF45D00  904D              mov.w   r5, 2[r4]
  FFF45D02  6611              mov.l   #1, r1
loc_FFF45D04:
  ; XREF IN: 0xFFF45CDB(Code_Near_Jump)
  FFF45D04  02                rts
