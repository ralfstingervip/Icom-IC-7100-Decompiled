; ============================================================================
; Function: sub_FFF1FA3D
; Address:  0xFFF1FA3D - 0xFFF1FA65 (size=40 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2C025 (sub_FFF2C025) [Code_Near_Call]
; ============================================================================

sub_FFF1FA3D:
  ; XREF IN: 0xFFF7F734(Data_Offset)
  FFF1FA3D  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FA43  6612              mov.l   #1, r2
  FFF1FA45  F456              btst    #6, [r5].b
  FFF1FA47  FCDB32            scgeu.l r3
  FFF1FA4A  EF21              mov.l   r2, r1
  FFF1FA4C  05D9C500          bsr.a   sub_FFF2C025  ; XREF OUT: 0xFFF2C025:sub_FFF2C025
  FFF1FA50  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FA56  F456              btst    #6, [r5].b
  FFF1FA58  1A                bne.s   loc_FFF1FA62  ; XREF OUT: 0xFFF1FA62:loc_FFF1FA62
  FFF1FA59  6101              cmp     #0, r1
  FFF1FA5B  14                beq.s   loc_FFF1FA5F  ; XREF OUT: 0xFFF1FA5F:loc_FFF1FA5F
  FFF1FA5C  6611              mov.l   #1, r1
  FFF1FA5E  02                rts
loc_FFF1FA5F:
  ; XREF IN: 0xFFF1FA5B(Code_Near_Jump)
  FFF1FA5F  6621              mov.l   #2, r1
  FFF1FA61  02                rts
loc_FFF1FA62:
  ; XREF IN: 0xFFF1FA58(Code_Near_Jump)
  FFF1FA62  6601              mov.l   #0, r1
  FFF1FA64  02                rts
