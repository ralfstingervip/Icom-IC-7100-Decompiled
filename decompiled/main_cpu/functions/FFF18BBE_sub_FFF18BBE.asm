; ============================================================================
; Function: sub_FFF18BBE
; Address:  0xFFF18BBE - 0xFFF18C06 (size=72 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0AE41 (sub_FFF0AE2F) [Code_Near_Call]
;   <- 0xFFF18B32 (sub_FFF18B18) [Code_Near_Call]
;   <- 0xFFF18CB9 (sub_FFF18CB1) [Code_Near_Call]
;   <- 0xFFF18DF1 (sub_FFF18D60) [Code_Near_Call]
; ============================================================================

sub_FFF18BBE:
  ; XREF IN: 0xFFF0AE41(Code_Near_Call), 0xFFF18B32(Code_Near_Call), 0xFFF18CB9(Code_Near_Call), 0xFFF18DF1(Code_Near_Call)
  FFF18BBE  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF18BC4  6601              mov.l   #0, r1
  FFF18BC6  F456              btst    #6, [r5].b
  FFF18BC8  203D              beq.b   loc_FFF18C05  ; XREF OUT: 0xFFF18C05:loc_FFF18C05
  FFF18BCA  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF18BD0  F456              btst    #6, [r5].b
  FFF18BD2  2033              beq.b   loc_FFF18C05  ; XREF OUT: 0xFFF18C05:loc_FFF18C05
  FFF18BD4  FB42C9B10000      mov.l   #byte_B1C9, r4  ; XREF OUT: 0x0000B1C9:byte_B1C9
  FFF18BDA  5845              movu.b  [r4], r5
  FFF18BDC  6105              cmp     #0, r5
  FFF18BDE  2127              bne.b   loc_FFF18C05  ; XREF OUT: 0xFFF18C05:loc_FFF18C05
  FFF18BE0  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF18BE6  F457              btst    #7, [r5].b
  FFF18BE8  211D              bne.b   loc_FFF18C05  ; XREF OUT: 0xFFF18C05:loc_FFF18C05
  FFF18BEA  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF18BF0  F457              btst    #7, [r5].b
  FFF18BF2  FCDB52            scgeu.l r5
  FFF18BF5  2110              bne.b   loc_FFF18C05  ; XREF OUT: 0xFFF18C05:loc_FFF18C05
  FFF18BF7  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF18BFD  59454D            movu.b  4Dh[r4], r5
  FFF18C00  6105              cmp     #0, r5
  FFF18C02  1B                bne.s   loc_FFF18C05  ; XREF OUT: 0xFFF18C05:loc_FFF18C05
  FFF18C03  6611              mov.l   #1, r1
loc_FFF18C05:
  ; XREF IN: 0xFFF18BC8(Code_Near_Jump), 0xFFF18BD2(Code_Near_Jump), 0xFFF18BDE(Code_Near_Jump), 0xFFF18BE8(Code_Near_Jump), 0xFFF18BF5(Code_Near_Jump), 0xFFF18C02(Code_Near_Jump)
  FFF18C05  02                rts
