; ============================================================================
; Function: sub_FFF06EED
; Address:  0xFFF06EED - 0xFFF06EFF (size=18 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF06ED1 (sub_FFF06ECA) [Code_Near_Call]
;   <- 0xFFF368DB (sub_FFF368D7) [Code_Near_Jump]
;   <- 0xFFF36D1E (sub_FFF36D10) [Code_Near_Call]
;   <- 0xFFF3A1CA (sub_FFF3A1B3) [Code_Near_Call]
;   <- 0xFFF3E929 (sub_FFF3E8D8) [Code_Near_Call]
;   <- 0xFFF3EBBE (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF3EF09 (sub_FFF3EF09) [Code_Near_Call]
;   <- 0xFFF3EF2D (sub_FFF3EF15) [Code_Near_Call]
;   <- 0xFFF3F3BC (sub_FFF3F28A) [Code_Near_Call]
; ============================================================================

sub_FFF06EED:
  ; XREF IN: 0xFFF06ED1(Code_Near_Call), 0xFFF368DB(Code_Near_Jump), 0xFFF36D1E(Code_Near_Call), 0xFFF3A1CA(Code_Near_Call), 0xFFF3E929(Code_Near_Call), 0xFFF3EBBE(Code_Near_Call), 0xFFF3EF09(Code_Near_Call), 0xFFF3EF2D(Code_Near_Call), ... (+1)
  FFF06EED  FB52BF8A0000      mov.l   #byte_8ABF, r5  ; XREF OUT: 0x00008ABF:byte_8ABF
  FFF06EF3  F457              btst    #7, [r5].b
  FFF06EF5  19                bne.s   loc_FFF06EFE  ; XREF OUT: 0xFFF06EFE:loc_FFF06EFE
  FFF06EF6  FB523D8A0000      mov.l   #byte_8A3D, r5  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF06EFC  F056              bset    #6, [r5].b
loc_FFF06EFE:
  ; XREF IN: 0xFFF06EF5(Code_Near_Jump)
  FFF06EFE  02                rts
