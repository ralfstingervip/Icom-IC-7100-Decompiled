; ============================================================================
; Function: sub_FFF06F1B
; Address:  0xFFF06F1B - 0xFFF06F2D (size=18 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF06F18 (sub_FFF06F11) [Code_Near_Jump]
;   <- 0xFFF368D7 (sub_FFF368D7) [Code_Near_Call]
;   <- 0xFFF36D22 (sub_FFF36D10) [Code_Near_Call]
;   <- 0xFFF3A1C6 (sub_FFF3A1B3) [Code_Near_Call]
;   <- 0xFFF3E92D (sub_FFF3E8D8) [Code_Near_Call]
;   <- 0xFFF3EBC2 (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF3EF0D (sub_FFF3EF09) [Code_Near_Call]
;   <- 0xFFF3EF31 (sub_FFF3EF15) [Code_Near_Call]
; ============================================================================

sub_FFF06F1B:
  ; XREF IN: 0xFFF06F18(Code_Near_Jump), 0xFFF368D7(Code_Near_Call), 0xFFF36D22(Code_Near_Call), 0xFFF3A1C6(Code_Near_Call), 0xFFF3E92D(Code_Near_Call), 0xFFF3EBC2(Code_Near_Call), 0xFFF3EF0D(Code_Near_Call), 0xFFF3EF31(Code_Near_Call)
  FFF06F1B  FB52BF8A0000      mov.l   #byte_8ABF, r5  ; XREF OUT: 0x00008ABF:byte_8ABF
  FFF06F21  F457              btst    #7, [r5].b
  FFF06F23  19                bne.s   loc_FFF06F2C  ; XREF OUT: 0xFFF06F2C:loc_FFF06F2C
  FFF06F24  FB523D8A0000      mov.l   #byte_8A3D, r5  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF06F2A  F057              bset    #7, [r5].b
loc_FFF06F2C:
  ; XREF IN: 0xFFF06F23(Code_Near_Jump)
  FFF06F2C  02                rts
