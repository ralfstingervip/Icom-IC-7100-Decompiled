; ============================================================================
; Function: sub_FFF3C762
; Address:  0xFFF3C762 - 0xFFF3C775 (size=19 bytes, chunks=1)
; ============================================================================

sub_FFF3C762:
  ; XREF IN: 0xFFF86B6C(Data_Offset), 0xFFF86DF4(Data_Offset)
  FFF3C762  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3C768  EF14              mov.l   r1, r4
  FFF3C76A  6601              mov.l   #0, r1
  FFF3C76C  F457              btst    #7, [r5].b
  FFF3C76E  16                beq.s   loc_FFF3C774  ; XREF OUT: 0xFFF3C774:loc_FFF3C774
  FFF3C76F  6611              mov.l   #1, r1
  FFF3C771  F84402            mov.b   #2, [r4]
loc_FFF3C774:
  ; XREF IN: 0xFFF3C76E(Code_Near_Jump)
  FFF3C774  02                rts
